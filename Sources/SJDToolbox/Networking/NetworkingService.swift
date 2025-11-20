import Foundation

/// A lightweight, dependency-free networking layer designed for Swift Packages.
///
/// `NetworkingService` allows you to send HTTP requests in a clean and structured way,
/// without relying on any external framework or platform-specific API.
///
/// ## Features
/// - Builds `URLRequest` instances from simple `APIRequest` descriptors
/// - Supports JSON decoding through `JSONDecoder`
/// - Automatically handles HTTP `204 No Content`
/// - Optional Bearer authentication header
/// - Optional verbose logging for debugging
/// - Test-friendly (can be mocked / injected)
///
/// ## Usage Example
/// ```swift
/// let service = NetworkingService(baseURL: URL(string: "https://api.example.com"))
/// let request = APIRequest(endpoint: "auth/login", httpMethod: .POST, body: jsonData)
/// let response: LoginDTO = try await service.request(request)
/// print(response)
/// ```
@available(iOS 15.0, macOS 12.0, *)
public final class NetworkingService {

    // MARK: - Singleton
    
    /// Shared singleton instance for simple use-cases and quick prototyping.
    ///
    /// Although available, dependency injection through dedicated instances
    /// is preferred for scalable architectures (ex: MVVM, Clean Architecture).
    @MainActor public static let shared = NetworkingService()
    
    // MARK: - Configuration Properties

    /// Base URL used to construct the full request URL.
    ///
    /// If provided:
    /// ```swift
    /// baseURL = https://api.example.com
    /// endpoint = "users/42"
    /// → https://api.example.com/users/42
    /// ```
    ///
    /// If `nil`, the endpoint must be a **full URL string**.
    public var baseURL: URL?

    /// Enables verbose request/response logging.
    ///
    /// Set to `true` during development, `false` for production.
    ///
    /// Example:
    /// ```
    /// 📡 Request URL: https://api.example.com/users
    /// 🧾 Response: {"id":42,"name":"Alice"}
    /// ```
    public var isLoggingEnabled: Bool = false

    // MARK: - Initializer

    /// Creates a new `NetworkingService` instance.
    ///
    /// - Parameters:
    ///   - baseURL: Optional base URL for relative endpoints.
    ///   - isLoggingEnabled: Enables or disables debug logging.
    public init(baseURL: URL? = nil, isLoggingEnabled: Bool = false) {
        self.baseURL = baseURL
        self.isLoggingEnabled = isLoggingEnabled
    }

    // MARK: - Public API
    
    /// Performs an HTTP request and decodes the JSON response into the expected type `T`.
    ///
    /// This method automatically:
    /// - builds the correct URL based on `baseURL` and `endpoint`
    /// - attaches a Bearer token if provided
    /// - encodes the request body
    /// - decodes JSON using `JSONDecoder`
    /// - handles `204 No Content` when the expected type is `EmptyResponse`
    ///
    /// ## Parameters
    /// - `apiRequest`: High-level request descriptor.
    /// - `responseType`: Expected return type (`Decodable`).
    /// - `token`: Optional authentication token (Bearer).
    ///
    /// ## Returns
    /// A decoded instance of type `T`.
    ///
    /// ## Throws
    /// - `URLError(.badURL)` if the URL cannot be built.
    /// - `URLError(.badServerResponse)` if the response is invalid.
    /// - `URLError(.cannotParseResponse)` for empty bodies when a non-empty response is expected.
    /// - JSON decoding errors when the response does not match type `T`.
    ///
    /// ## Special Case — HTTP 204
    /// If the server returns *no body* (status code `204`) **and** `T == EmptyResponse`,
    /// this method returns an empty `EmptyResponse()` instance.
    public func request<T: Decodable>(
        _ apiRequest: APIRequest,
        responseType: T.Type = T.self,
        token: String? = nil
    ) async throws -> T {

        let url = try buildURL(for: apiRequest)

        if isLoggingEnabled {
            print("📡 Request URL:", url.absoluteString)
        }

        var request = URLRequest(url: url)
        request.httpMethod = apiRequest.httpMethod.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if let token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body = apiRequest.body {
            request.httpBody = body
        }

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        // 204 or empty body → return EmptyResponse if expected
        if httpResponse.statusCode == 204 || data.isEmpty {
            if T.self == EmptyResponse.self {
                return EmptyResponse() as! T
            }
            throw URLError(.cannotParseResponse)
        }

        if isLoggingEnabled {
            print("🧾 Response:", String(data: data, encoding: .utf8) ?? "Non décodable")
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        return try decoder.decode(T.self, from: data)
    }

    // MARK: - URL Builder

    /// Constructs a valid `URL` based on `baseURL` and the request endpoint.
    ///
    /// - Returns: A fully resolved `URL`.
    /// - Throws: `URLError(.badURL)` if invalid.
    private func buildURL(for apiRequest: APIRequest) throws -> URL {
        if let baseURL {
            return baseURL.appendingPathComponent(apiRequest.endpoint)
        } else {
            guard let url = URL(string: apiRequest.endpoint) else {
                throw URLError(.badURL)
            }
            return url
        }
    }
}
