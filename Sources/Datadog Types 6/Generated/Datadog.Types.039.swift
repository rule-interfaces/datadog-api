public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var orgSite: String
        public var orgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(orgSite: String, orgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.orgSite = orgSite
            self.orgUuid = orgUuid
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
