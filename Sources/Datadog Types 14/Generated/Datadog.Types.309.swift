public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationRuleTuningSuggestion: Hashable, Sendable, JSON.Coded {
        public var actionType: String
        public var conditions: [Datadog.SecurityAgentInvestigationRuleTuningCondition]
        public var description: String
        public var id: String
        public var matchLogic: String
        public var recommended: Bool
        public var ruleId: String
        public var title: String
        public var warning: String
        public var why: String
        public var estimatedSilencedCount: Int64?

        public init(
            actionType: String,
            conditions: [Datadog.SecurityAgentInvestigationRuleTuningCondition],
            description: String,
            id: String,
            matchLogic: String,
            recommended: Bool,
            ruleId: String,
            title: String,
            warning: String,
            why: String,
            estimatedSilencedCount: Int64? = nil
        ) {
            self.actionType = actionType
            self.conditions = conditions
            self.description = description
            self.id = id
            self.matchLogic = matchLogic
            self.recommended = recommended
            self.ruleId = ruleId
            self.title = title
            self.warning = warning
            self.why = why
            self.estimatedSilencedCount = estimatedSilencedCount
        }
    }
}
