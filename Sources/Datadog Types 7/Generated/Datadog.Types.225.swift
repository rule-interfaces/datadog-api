public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationContextKnowledge: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var id: String
        public var explanation: String?

        public init(content: String, id: String, explanation: String? = nil) {
            self.content = content
            self.id = id
            self.explanation = explanation
        }
    }
}
