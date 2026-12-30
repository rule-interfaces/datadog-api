public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var arnPattern: String
        public var capabilities: [String]?
        public var parEnrollmentEnabled: Bool?

        public init(arnPattern: String, capabilities: [String]? = nil, parEnrollmentEnabled: Bool? = nil) {
            self.arnPattern = arnPattern
            self.capabilities = capabilities
            self.parEnrollmentEnabled = parEnrollmentEnabled
        }
    }
}
