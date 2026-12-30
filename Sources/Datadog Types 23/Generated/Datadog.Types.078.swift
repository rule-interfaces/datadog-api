public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MonitorUserTemplateResponseDataWithVersions?

        public init(data: Datadog.MonitorUserTemplateResponseDataWithVersions? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shift: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ShiftData?
        public var included: [Datadog.ScheduleUser]?

        public init(data: Datadog.ShiftData? = nil, included: [Datadog.ScheduleUser]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
