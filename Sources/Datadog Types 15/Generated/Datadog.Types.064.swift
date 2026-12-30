public import Datadog_Types_1
public import Datadog_Types_8
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1EventResponse: Hashable, Sendable, JSON.Coded {
        public var event: Datadog.V1Event?
        public var status: String?

        public init(event: Datadog.V1Event? = nil, status: String? = nil) {
            self.event = event
            self.status = status
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsLocations: Hashable, Sendable, JSON.Coded {
        public var locations: [Datadog.SyntheticsLocation]?

        public init(locations: [Datadog.SyntheticsLocation]? = nil) {
            self.locations = locations
        }
    }
}
