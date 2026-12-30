public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentRuleDataResponse]

        public init(data: [Datadog.IncidentRuleDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentRuleDataResponse

        public init(data: Datadog.IncidentRuleDataResponse) {
            self.data = data
        }
    }
}
