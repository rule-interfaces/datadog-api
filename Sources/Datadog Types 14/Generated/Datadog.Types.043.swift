public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSituationalKnowledgeCreateAttributes
        public let type: Datadog.SecurityAgentSituationalKnowledgeCreateData.TypeValue

        public init(attributes: Datadog.SecurityAgentSituationalKnowledgeCreateAttributes) {
            self.attributes = attributes
            self.type = .situationalKnowledge
        }

        private init(attributes: Datadog.SecurityAgentSituationalKnowledgeCreateAttributes, type: Datadog.SecurityAgentSituationalKnowledgeCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSituationalKnowledgeCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case situationalKnowledge = "situational_knowledge"
    }
}
