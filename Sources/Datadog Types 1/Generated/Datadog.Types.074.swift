public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRulesetRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var shortDescription: String

        public init(description: String, name: String, shortDescription: String) {
            self.description = description
            self.name = name
            self.shortDescription = shortDescription
        }
    }
}
