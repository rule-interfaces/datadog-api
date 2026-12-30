public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormDataAttributes: Hashable, Sendable, JSON.Coded {
        public var active: Bool
        public var anonymous: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var datastoreConfig: Datadog.FormDatastoreConfigAttributes
        public var description: String
        public var idpSurvey: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var orgId: Int64
        public var selfService: Bool
        public var singleResponse: Bool
        public var userId: Int64
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasSubmitted: Bool?
        public var publication: Datadog.FormPublicationAttributes?
        public var version: Datadog.FormVersionAttributes?

        @inline(never)
        public init(
            active: Bool,
            anonymous: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            datastoreConfig: Datadog.FormDatastoreConfigAttributes,
            description: String,
            idpSurvey: Bool,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            orgId: Int64,
            selfService: Bool,
            singleResponse: Bool,
            userId: Int64,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasSubmitted: Bool? = nil,
            publication: Datadog.FormPublicationAttributes? = nil,
            version: Datadog.FormVersionAttributes? = nil
        ) {
            self.active = active
            self.anonymous = anonymous
            self.createdAt = createdAt
            self.datastoreConfig = datastoreConfig
            self.description = description
            self.idpSurvey = idpSurvey
            self.modifiedAt = modifiedAt
            self.name = name
            self.orgId = orgId
            self.selfService = selfService
            self.singleResponse = singleResponse
            self.userId = userId
            self.userUuid = userUuid
            self.endDate = endDate
            self.hasSubmitted = hasSubmitted
            self.publication = publication
            self.version = version
        }
    }
}
