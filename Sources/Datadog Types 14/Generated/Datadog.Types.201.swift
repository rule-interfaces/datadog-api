public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Integrations: Hashable, Sendable, JSON.Coded {
        public var opsgenie: Datadog.ServiceDefinitionV2Opsgenie?
        public var pagerduty: String?

        public init(opsgenie: Datadog.ServiceDefinitionV2Opsgenie? = nil, pagerduty: String? = nil) {
            self.opsgenie = opsgenie
            self.pagerduty = pagerduty
        }
    }
}
