public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptMessagePlaceholder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.LLMObsPromptMessagePlaceholder.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .placeholder
        }

        private init(name: String, type: Datadog.LLMObsPromptMessagePlaceholder.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.LLMObsPromptMessagePlaceholder.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsPromptMessagePlaceholder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case placeholder
    }
}
