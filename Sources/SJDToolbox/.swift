import Foundation
import CoreImage.CIFilterBuiltins

extension String {
    public var containsANumber: Bool {
        self.filter({$0.isNumber}).count != 0
    }
    public var clearForUrl: String {
        self.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? self
    }
}
