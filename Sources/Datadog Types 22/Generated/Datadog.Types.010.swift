public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AutomationRule

        public init(data: Datadog.AutomationRule) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CaseView]

        public init(data: [Datadog.CaseView]) {
            self.data = data
        }
    }
}
