public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentIntegrationMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentIntegrationMetadataResponseData
        public var included: [Datadog.User]?

        public init(data: Datadog.IncidentIntegrationMetadataResponseData, included: [Datadog.User]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
