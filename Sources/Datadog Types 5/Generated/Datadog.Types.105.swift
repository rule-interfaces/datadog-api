public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingSignalAttributes: Hashable, Sendable, JSON.Coded {
        public var eventTrackerId: String
        public var severity: String
        public var title: String
        public var triggerTimeMs: Int64

        public init(eventTrackerId: String, severity: String, title: String, triggerTimeMs: Int64) {
            self.eventTrackerId = eventTrackerId
            self.severity = severity
            self.title = title
            self.triggerTimeMs = triggerTimeMs
        }
    }
}
