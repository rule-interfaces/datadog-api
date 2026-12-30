import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3DatadogIntegrationOpsgenie: Hashable, Sendable, JSON.Coded {
        @Named("serviceURL")
        public var serviceUrl: String
        public var region: String?

        public init(serviceUrl: String, region: String? = nil) {
            self.serviceUrl = serviceUrl
            self.region = region
        }
    }
}
