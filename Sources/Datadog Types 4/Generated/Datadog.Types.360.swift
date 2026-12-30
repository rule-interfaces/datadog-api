public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptInclude: Hashable, Sendable, JSON.Coded {
        public var promptId: String
        public var version: Int64
        public var items: [Int64]?

        public init(promptId: String, version: Int64, items: [Int64]? = nil) {
            self.promptId = promptId
            self.version = version
            self.items = items
        }
    }
}
