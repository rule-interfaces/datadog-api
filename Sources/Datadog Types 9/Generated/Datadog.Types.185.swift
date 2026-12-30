public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WatcherDataAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var lastWatchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var watchCount: Int32
        public var icon: String?
        public var name: String?

        public init(handle: String, lastWatchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, watchCount: Int32, icon: String? = nil, name: String? = nil) {
            self.handle = handle
            self.lastWatchedAt = lastWatchedAt
            self.watchCount = watchCount
            self.icon = icon
            self.name = name
        }
    }
}
