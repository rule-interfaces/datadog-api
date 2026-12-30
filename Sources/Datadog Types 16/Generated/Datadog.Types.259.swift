public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRulesetRequestDataAttributesRulesItems: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var mapping: Datadog.DataAttributesRulesItemsMapping?
        public var metadata: [String: String]?
        public var query: Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery?
        public var referenceTable: Datadog.CreateRulesetRequestDataAttributesRulesItemsReferenceTable?

        public init(
            enabled: Bool,
            name: String,
            mapping: Datadog.DataAttributesRulesItemsMapping? = nil,
            metadata: [String: String]? = nil,
            query: Datadog.CreateRulesetRequestDataAttributesRulesItemsQuery? = nil,
            referenceTable: Datadog.CreateRulesetRequestDataAttributesRulesItemsReferenceTable? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.mapping = mapping
            self.metadata = metadata
            self.query = query
            self.referenceTable = referenceTable
        }
    }
}
