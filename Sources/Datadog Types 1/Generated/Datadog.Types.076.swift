public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var arnPattern: String
        public var capabilities: [String]?

        public init(arnPattern: String, capabilities: [String]? = nil) {
            self.arnPattern = arnPattern
            self.capabilities = capabilities
        }
    }
}
