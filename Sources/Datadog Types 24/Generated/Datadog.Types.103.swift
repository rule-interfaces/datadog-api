public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScheduleData?
        public var included: [Datadog.ScheduleDataIncludedItem]?

        public init(data: Datadog.ScheduleData? = nil, included: [Datadog.ScheduleDataIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
