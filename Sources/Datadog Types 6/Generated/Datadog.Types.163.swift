public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistsSessionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var sessionEvent: JSON?
        public var track: String?

        public init(sessionEvent: JSON? = nil, track: String? = nil) {
            self.sessionEvent = sessionEvent
            self.track = track
        }
    }
}
