public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes
        public var id: String
        public let type: Datadog.SecurityAgentSituationalKnowledgeUpdateData.TypeValue

        public init(attributes: Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .situationalKnowledge
        }

        private init(attributes: Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes, id: String, type: Datadog.SecurityAgentSituationalKnowledgeUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSituationalKnowledgeUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case situationalKnowledge = "situational_knowledge"
    }
}
