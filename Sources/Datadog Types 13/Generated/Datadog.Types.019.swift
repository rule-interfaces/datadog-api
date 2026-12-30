public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyOverrideUpdateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupPolicyOverrideUpdateData.TypeValue

        public init(attributes: Datadog.OrgGroupPolicyOverrideUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .orgGroupPolicyOverrides
        }

        private init(attributes: Datadog.OrgGroupPolicyOverrideUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OrgGroupPolicyOverrideUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgGroupPolicyOverrideUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyOverrideUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicyOverrides = "org_group_policy_overrides"
    }
}
