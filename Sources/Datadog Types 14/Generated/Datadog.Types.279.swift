public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationMitigationSuggestion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var rationale: String
        public var recommended: Bool
        public var step: Int64
        public var title: String
        public var actions: [Datadog.SecurityAgentInvestigationMitigationAction]?
        public var scopeNote: String?

        public init(id: String, rationale: String, recommended: Bool, step: Int64, title: String, actions: [Datadog.SecurityAgentInvestigationMitigationAction]? = nil, scopeNote: String? = nil) {
            self.id = id
            self.rationale = rationale
            self.recommended = recommended
            self.step = step
            self.title = title
            self.actions = actions
            self.scopeNote = scopeNote
        }
    }
}
