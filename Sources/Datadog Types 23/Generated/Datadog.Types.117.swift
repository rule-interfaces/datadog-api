public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_20
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DueDateRuleDataResponse]
        public var links: Datadog.SecurityAutomationRulesLinks
        public var meta: Datadog.SecurityAutomationRulesMeta

        public init(data: [Datadog.DueDateRuleDataResponse], links: Datadog.SecurityAutomationRulesLinks, meta: Datadog.SecurityAutomationRulesMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
