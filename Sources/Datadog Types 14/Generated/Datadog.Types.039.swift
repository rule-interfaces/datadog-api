public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentGlobalKnowledgeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentGlobalKnowledgeUpdateAttributes
        public let type: Datadog.SecurityAgentGlobalKnowledgeUpdateData.TypeValue

        public init(attributes: Datadog.SecurityAgentGlobalKnowledgeUpdateAttributes) {
            self.attributes = attributes
            self.type = .globalKnowledge
        }

        private init(attributes: Datadog.SecurityAgentGlobalKnowledgeUpdateAttributes, type: Datadog.SecurityAgentGlobalKnowledgeUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentGlobalKnowledgeUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentGlobalKnowledgeUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case globalKnowledge = "global_knowledge"
    }
}
