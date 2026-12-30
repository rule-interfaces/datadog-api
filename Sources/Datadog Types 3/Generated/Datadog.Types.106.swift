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
    public struct FormPublicationAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var formVersion: Int64
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var orgId: Int64
        public var publishSeq: Int64
        public var userId: Int64
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            formVersion: Int64,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            orgId: Int64,
            publishSeq: Int64,
            userId: Int64,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: String? = nil
        ) {
            self.createdAt = createdAt
            self.formId = formId
            self.formVersion = formVersion
            self.modifiedAt = modifiedAt
            self.orgId = orgId
            self.publishSeq = publishSeq
            self.userId = userId
            self.userUuid = userUuid
            self.id = id
        }
    }
}
