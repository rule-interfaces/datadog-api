public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetTracersResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetTracersResponseData
        public var meta: Datadog.FleetTracersResponseMeta?

        public init(data: Datadog.FleetTracersResponseData, meta: Datadog.FleetTracersResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetSchedule?

        public init(data: Datadog.FleetSchedule? = nil) {
            self.data = data
        }
    }
}
