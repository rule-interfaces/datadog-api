public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRulesetRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var rules: [Datadog.CustomRule]?
        public var shortDescription: String?

        public init(name: String, description: String? = nil, rules: [Datadog.CustomRule]? = nil, shortDescription: String? = nil) {
            self.name = name
            self.description = description
            self.rules = rules
            self.shortDescription = shortDescription
        }
    }
}
