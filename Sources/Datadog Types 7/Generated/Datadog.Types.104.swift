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
    public struct SnapshotDataAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var createdByHandle: String?
        public var createdByUserId: Int64?
        public var deviceType: String?
        public var eventId: String?
        public var isDeviceTypeSelectedByUser: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgId: Int64?
        public var sessionId: String?
        public var snapshotName: String?
        public var start: Int64?
        public var viewId: String?
        public var viewName: String?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            createdByHandle: String? = nil,
            createdByUserId: Int64? = nil,
            deviceType: String? = nil,
            eventId: String? = nil,
            isDeviceTypeSelectedByUser: Bool? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgId: Int64? = nil,
            sessionId: String? = nil,
            snapshotName: String? = nil,
            start: Int64? = nil,
            viewId: String? = nil,
            viewName: String? = nil
        ) {
            self.applicationId = applicationId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.createdByHandle = createdByHandle
            self.createdByUserId = createdByUserId
            self.deviceType = deviceType
            self.eventId = eventId
            self.isDeviceTypeSelectedByUser = isDeviceTypeSelectedByUser
            self.modifiedAt = modifiedAt
            self.orgId = orgId
            self.sessionId = sessionId
            self.snapshotName = snapshotName
            self.start = start
            self.viewId = viewId
            self.viewName = viewName
        }
    }
}
