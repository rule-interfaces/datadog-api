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
    public struct OrgGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var ownerOrgSite: String
        public var ownerOrgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            ownerOrgSite: String,
            ownerOrgUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.name = name
            self.ownerOrgSite = ownerOrgSite
            self.ownerOrgUuid = ownerOrgUuid
        }
    }
}
