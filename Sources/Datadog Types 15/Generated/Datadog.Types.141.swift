public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestOptionsScheduling: Hashable, Sendable, JSON.Coded {
        public var timeframes: [Datadog.SyntheticsTestOptionsSchedulingTimeframe]
        public var timezone: String

        public init(timeframes: [Datadog.SyntheticsTestOptionsSchedulingTimeframe], timezone: String) {
            self.timeframes = timeframes
            self.timezone = timezone
        }
    }
}
