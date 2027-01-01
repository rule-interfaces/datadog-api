public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRequestProxy: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [String: String]?

        public init(url: String, headers: [String: String]? = nil) {
            self.url = url
            self.headers = headers
        }
    }
}
