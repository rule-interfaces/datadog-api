public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyCreateAttributes
        public var relationships: Datadog.OrgGroupPolicyCreateRelationships
        public let type: Datadog.OrgGroupPolicyCreateData.TypeValue

        public init(attributes: Datadog.OrgGroupPolicyCreateAttributes, relationships: Datadog.OrgGroupPolicyCreateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .orgGroupPolicies
        }

        private init(attributes: Datadog.OrgGroupPolicyCreateAttributes, relationships: Datadog.OrgGroupPolicyCreateRelationships, type: Datadog.OrgGroupPolicyCreateData.TypeValue) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgGroupPolicyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicies = "org_group_policies"
    }
}
