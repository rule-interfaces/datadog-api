import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV1Info: Hashable, Sendable, JSON.Coded {
        @Named("dd-service")
        public var ddService: String
        public var description: String?
        @Named("display-name")
        public var displayName: String?
        @Named("service-tier")
        public var serviceTier: String?

        public init(ddService: String, description: String? = nil, displayName: String? = nil, serviceTier: String? = nil) {
            self.ddService = ddService
            self.description = description
            self.displayName = displayName
            self.serviceTier = serviceTier
        }
    }
}
