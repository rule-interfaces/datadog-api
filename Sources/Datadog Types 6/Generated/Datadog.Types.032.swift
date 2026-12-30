public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgSAMLPreferencesAttributes: Hashable, Sendable, JSON.Coded {
        public var defaultRoleUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var jitDomains: [String]

        public init(defaultRoleUuids: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], jitDomains: [String]) {
            self.defaultRoleUuids = defaultRoleUuids
            self.jitDomains = jitDomains
        }
    }
}
