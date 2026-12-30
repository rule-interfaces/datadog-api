public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.TicketCreationRuleActionResponse
        public var createdAt: Int64
        public var createdBy: Datadog.AutomationRuleCreatedBy
        public var enabled: Bool
        public var modifiedAt: Int64
        public var modifiedBy: Datadog.AutomationRuleModifiedBy
        public var name: String
        public var rule: Datadog.AutomationRuleScope

        public init(
            action: Datadog.TicketCreationRuleActionResponse,
            createdAt: Int64,
            createdBy: Datadog.AutomationRuleCreatedBy,
            enabled: Bool,
            modifiedAt: Int64,
            modifiedBy: Datadog.AutomationRuleModifiedBy,
            name: String,
            rule: Datadog.AutomationRuleScope
        ) {
            self.action = action
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.rule = rule
        }
    }
}
