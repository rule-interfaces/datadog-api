public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRulesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SecurityIaCCustomRulesResponseMetaPage

        public init(page: Datadog.SecurityIaCCustomRulesResponseMetaPage) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAutomationRulesMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SecurityAutomationRulesPageInfo

        public init(page: Datadog.SecurityAutomationRulesPageInfo) {
            self.page = page
        }
    }
}
