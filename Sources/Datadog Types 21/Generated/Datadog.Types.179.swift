public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicySuggestionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicySuggestionAttributes
        public var id: String
        public let type: Datadog.OrgGroupPolicySuggestionData.TypeValue
        public var relationships: Datadog.OrgGroupPolicySuggestionRelationships?

        public init(attributes: Datadog.OrgGroupPolicySuggestionAttributes, id: String, relationships: Datadog.OrgGroupPolicySuggestionRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgGroupPolicySuggestions
        }

        private init(
            attributes: Datadog.OrgGroupPolicySuggestionAttributes,
            id: String,
            type: Datadog.OrgGroupPolicySuggestionData.TypeValue,
            relationships: Datadog.OrgGroupPolicySuggestionRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.OrgGroupPolicySuggestionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicySuggestionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicySuggestions = "org_group_policy_suggestions"
    }
}
