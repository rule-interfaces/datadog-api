public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridColorStop: Hashable, Sendable, JSON.Coded {
        public var color: Datadog.HeatgridColor
        public var position: Int64

        public init(color: Datadog.HeatgridColor, position: Int64) {
            self.color = color
            self.position = position
        }
    }
}
