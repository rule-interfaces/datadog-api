public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1Integrations: Hashable, Sendable, JSON.Coded {
        public var opsgenie: Datadog.ServiceDefinitionV2Dot1Opsgenie?
        public var pagerduty: Datadog.ServiceDefinitionV2Dot1Pagerduty?

        public init(opsgenie: Datadog.ServiceDefinitionV2Dot1Opsgenie? = nil, pagerduty: Datadog.ServiceDefinitionV2Dot1Pagerduty? = nil) {
            self.opsgenie = opsgenie
            self.pagerduty = pagerduty
        }
    }
}
