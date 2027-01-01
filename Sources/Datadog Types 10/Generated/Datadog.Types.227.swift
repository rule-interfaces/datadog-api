public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3Integrations: Hashable, Sendable, JSON.Coded {
        public var opsgenie: Datadog.EntityV3DatadogIntegrationOpsgenie?
        public var pagerduty: Datadog.EntityV3DatadogIntegrationPagerduty?

        public init(opsgenie: Datadog.EntityV3DatadogIntegrationOpsgenie? = nil, pagerduty: Datadog.EntityV3DatadogIntegrationPagerduty? = nil) {
            self.opsgenie = opsgenie
            self.pagerduty = pagerduty
        }
    }
}
