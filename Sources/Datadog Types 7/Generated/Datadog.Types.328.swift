public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV1Integrations: Hashable, Sendable, JSON.Coded {
        public var pagerduty: String?

        public init(pagerduty: String? = nil) {
            self.pagerduty = pagerduty
        }
    }
}
