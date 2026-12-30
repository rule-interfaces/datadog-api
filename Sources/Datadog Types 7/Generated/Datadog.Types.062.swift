public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentGlobalKnowledgeUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
