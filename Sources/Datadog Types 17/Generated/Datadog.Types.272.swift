public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsResponseDataAttributesRulesetsItems: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        public var rules: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItems]
        public var shortDescription: String

        public init(description: String, id: String, name: String, rules: [Datadog.GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItems], shortDescription: String) {
            self.description = description
            self.id = id
            self.name = name
            self.rules = rules
            self.shortDescription = shortDescription
        }
    }
}
