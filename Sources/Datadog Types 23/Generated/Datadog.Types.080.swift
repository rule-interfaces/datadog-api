public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OverrideData]
        public var included: [Datadog.ScheduleUser]?

        public init(data: [Datadog.OverrideData], included: [Datadog.ScheduleUser]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
