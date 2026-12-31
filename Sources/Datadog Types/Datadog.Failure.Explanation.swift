public import JSON
public import JSON_Macros
import Product_Macro

extension Datadog.Failure {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var status: String?
        public var code: String?
        public var title: String?
        public var detail: String?
        public var source: Source?
    }
}
