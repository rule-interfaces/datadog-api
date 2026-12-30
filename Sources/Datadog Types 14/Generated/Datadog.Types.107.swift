public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionBatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var actions: [Datadog.SecurityMonitoringRuleHygieneActionBatchItem]

        public init(actions: [Datadog.SecurityMonitoringRuleHygieneActionBatchItem]) {
            self.actions = actions
        }
    }
}
