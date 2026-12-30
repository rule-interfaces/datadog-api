public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyUpdateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupPolicyUpdateData.TypeValue

        public init(attributes: Datadog.OrgGroupPolicyUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .orgGroupPolicies
        }

        private init(attributes: Datadog.OrgGroupPolicyUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OrgGroupPolicyUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgGroupPolicyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicies = "org_group_policies"
    }
}
