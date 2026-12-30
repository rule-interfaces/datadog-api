public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyOverrideCreateAttributes
        public var relationships: Datadog.OrgGroupPolicyOverrideCreateRelationships
        public let type: Datadog.OrgGroupPolicyOverrideCreateData.TypeValue

        public init(attributes: Datadog.OrgGroupPolicyOverrideCreateAttributes, relationships: Datadog.OrgGroupPolicyOverrideCreateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .orgGroupPolicyOverrides
        }

        private init(
            attributes: Datadog.OrgGroupPolicyOverrideCreateAttributes,
            relationships: Datadog.OrgGroupPolicyOverrideCreateRelationships,
            type: Datadog.OrgGroupPolicyOverrideCreateData.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgGroupPolicyOverrideCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyOverrideCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicyOverrides = "org_group_policy_overrides"
    }
}
