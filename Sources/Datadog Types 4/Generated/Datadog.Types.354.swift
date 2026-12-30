public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapExpandedPrefix: Hashable, Sendable, JSON.Coded {
        public var events: [String]
        public var pathLimit: Int64?

        public init(events: [String], pathLimit: Int64? = nil) {
            self.events = events
            self.pathLimit = pathLimit
        }
    }
}
