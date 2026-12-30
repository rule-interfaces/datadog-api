public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOTimeSliceSpec: Hashable, Sendable, JSON.Coded {
        public var timeSlice: Datadog.SLOTimeSliceCondition

        public init(timeSlice: Datadog.SLOTimeSliceCondition) {
            self.timeSlice = timeSlice
        }
    }
}
