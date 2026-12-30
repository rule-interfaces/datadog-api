public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleV2NotificationRule: Hashable, Sendable, JSON.Coded {
        public var handles: [String]?
        public var tags: [String]?

        public init(handles: [String]? = nil, tags: [String]? = nil) {
            self.handles = handles
            self.tags = tags
        }
    }
}
