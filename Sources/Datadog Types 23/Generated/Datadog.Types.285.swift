public import Coder
public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_6
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var journeyRum: Datadog.RUMOperationJourneyRUM
        public var name: String
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var category: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Datadog.RUMOperationUser?
        public var description: String?
        public var displayName: String?
        public var featureIds: [String]?
        public var orgId: Int64?
        public var paused: Bool?
        public var tags: [String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Datadog.RUMOperationUser?

        public init(
            journeyRum: Datadog.RUMOperationJourneyRUM,
            name: String,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Datadog.RUMOperationUser? = nil,
            description: String? = nil,
            displayName: String? = nil,
            featureIds: [String]? = nil,
            orgId: Int64? = nil,
            paused: Bool? = nil,
            tags: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Datadog.RUMOperationUser? = nil
        ) {
            self.journeyRum = journeyRum
            self.name = name
            self.applicationId = applicationId
            self.category = category
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.displayName = displayName
            self.featureIds = featureIds
            self.orgId = orgId
            self.paused = paused
            self.tags = tags
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
