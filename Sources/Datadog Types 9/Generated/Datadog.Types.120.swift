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
    public struct WatchDataAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventId: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataSource: String?

        public init(applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, eventId: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, dataSource: String? = nil) {
            self.applicationId = applicationId
            self.eventId = eventId
            self.timestamp = timestamp
            self.dataSource = dataSource
        }
    }
}
