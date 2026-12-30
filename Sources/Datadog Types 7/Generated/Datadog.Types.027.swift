public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotCreateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var deviceType: String
        public var eventId: String
        public var isDeviceTypeSelectedByUser: Bool
        public var snapshotName: String
        public var start: Int64
        public var viewName: String
        public var sessionId: String?
        public var viewId: String?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            deviceType: String,
            eventId: String,
            isDeviceTypeSelectedByUser: Bool,
            snapshotName: String,
            start: Int64,
            viewName: String,
            sessionId: String? = nil,
            viewId: String? = nil
        ) {
            self.applicationId = applicationId
            self.deviceType = deviceType
            self.eventId = eventId
            self.isDeviceTypeSelectedByUser = isDeviceTypeSelectedByUser
            self.snapshotName = snapshotName
            self.start = start
            self.viewName = viewName
            self.sessionId = sessionId
            self.viewId = viewId
        }
    }
}
