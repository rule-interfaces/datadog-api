public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetSchedulesV2Response: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetScheduleV2]
        public var meta: Datadog.FleetSchedulesV2ResponseMeta?

        public init(data: [Datadog.FleetScheduleV2], meta: Datadog.FleetSchedulesV2ResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetScheduleV2

        public init(data: Datadog.FleetScheduleV2) {
            self.data = data
        }
    }
}
