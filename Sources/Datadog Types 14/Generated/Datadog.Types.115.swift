public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentGlobalKnowledgeData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentGlobalKnowledgeAttributes
        public var id: String
        public let type: Datadog.SecurityAgentGlobalKnowledgeData.TypeValue

        public init(attributes: Datadog.SecurityAgentGlobalKnowledgeAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .globalKnowledge
        }

        private init(attributes: Datadog.SecurityAgentGlobalKnowledgeAttributes, id: String, type: Datadog.SecurityAgentGlobalKnowledgeData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentGlobalKnowledgeData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentGlobalKnowledgeData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case globalKnowledge = "global_knowledge"
    }
}
