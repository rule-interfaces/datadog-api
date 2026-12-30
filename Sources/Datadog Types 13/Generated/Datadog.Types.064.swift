public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyConfigAttributes
        public var id: String
        public let type: Datadog.OrgGroupPolicyConfigData.TypeValue

        public init(attributes: Datadog.OrgGroupPolicyConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .orgGroupPolicyConfigs
        }

        private init(attributes: Datadog.OrgGroupPolicyConfigAttributes, id: String, type: Datadog.OrgGroupPolicyConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgGroupPolicyConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicyConfigs = "org_group_policy_configs"
    }
}
