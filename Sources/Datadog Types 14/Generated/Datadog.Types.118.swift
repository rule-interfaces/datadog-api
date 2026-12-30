public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSituationalKnowledgeAttributes
        public var id: String
        public let type: Datadog.SecurityAgentSituationalKnowledgeData.TypeValue

        public init(attributes: Datadog.SecurityAgentSituationalKnowledgeAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .situationalKnowledge
        }

        private init(attributes: Datadog.SecurityAgentSituationalKnowledgeAttributes, id: String, type: Datadog.SecurityAgentSituationalKnowledgeData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSituationalKnowledgeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case situationalKnowledge = "situational_knowledge"
    }
}
