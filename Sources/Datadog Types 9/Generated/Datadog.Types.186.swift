public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewershipHistorySessionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var lastWatchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventId: String?
        public var sessionEvent: JSON?
        public var track: String?

        public init(lastWatchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, eventId: String? = nil, sessionEvent: JSON? = nil, track: String? = nil) {
            self.lastWatchedAt = lastWatchedAt
            self.eventId = eventId
            self.sessionEvent = sessionEvent
            self.track = track
        }
    }
}
