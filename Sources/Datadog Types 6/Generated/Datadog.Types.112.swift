public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var orgSite: String
        public var orgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var content: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orgSite: String,
            orgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            content: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.orgSite = orgSite
            self.orgUuid = orgUuid
            self.content = content
        }
    }
}
