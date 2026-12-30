public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleActionParameters: Hashable, Sendable, JSON.Coded {
        public var grpcStatusCode: Int64?
        public var location: String?
        public var statusCode: Int64?
        public var type: String?

        public init(grpcStatusCode: Int64? = nil, location: String? = nil, statusCode: Int64? = nil, type: String? = nil) {
            self.grpcStatusCode = grpcStatusCode
            self.location = location
            self.statusCode = statusCode
            self.type = type
        }
    }
}
