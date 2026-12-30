public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringRuleHygieneActionData]

        public init(data: [Datadog.SecurityMonitoringRuleHygieneActionData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleHygieneActionData

        public init(data: Datadog.SecurityMonitoringRuleHygieneActionData) {
            self.data = data
        }
    }
}
