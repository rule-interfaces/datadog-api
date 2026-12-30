public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAPIEndpoint: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var path: String?

        public init(method: String? = nil, path: String? = nil) {
            self.method = method
            self.path = path
        }
    }
}
