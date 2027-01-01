public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridColorBin: Hashable, Sendable, JSON.Coded {
        public var color: Datadog.HeatgridColor
        public var label: String?
        public var lowerBound: Double?

        public init(color: Datadog.HeatgridColor, label: String? = nil, lowerBound: Double? = nil) {
            self.color = color
            self.label = label
            self.lowerBound = lowerBound
        }
    }
}
