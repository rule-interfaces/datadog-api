public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotUpdateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var eventId: String
        public var isDeviceTypeSelectedByUser: Bool
        public var start: Int64
        public var sessionId: String?
        public var viewId: String?

        public init(eventId: String, isDeviceTypeSelectedByUser: Bool, start: Int64, sessionId: String? = nil, viewId: String? = nil) {
            self.eventId = eventId
            self.isDeviceTypeSelectedByUser = isDeviceTypeSelectedByUser
            self.start = start
            self.sessionId = sessionId
            self.viewId = viewId
        }
    }
}
