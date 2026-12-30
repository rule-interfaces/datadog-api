import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1Pagerduty: Hashable, Sendable, JSON.Coded {
        @Named("service-url")
        public var serviceUrl: String?

        public init(serviceUrl: String? = nil) {
            self.serviceUrl = serviceUrl
        }
    }
}
