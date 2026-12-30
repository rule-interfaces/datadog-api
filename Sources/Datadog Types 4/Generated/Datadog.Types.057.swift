public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsUpdatePromptDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var title: String?

        public init(description: String? = nil, title: String? = nil) {
            self.description = description
            self.title = title
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpansResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
