public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventListResponse: Hashable, Sendable, JSON.Coded {
        public var events: [Datadog.V1Event]?
        public var status: String?

        public init(events: [Datadog.V1Event]? = nil, status: String? = nil) {
            self.events = events
            self.status = status
        }
    }
}
