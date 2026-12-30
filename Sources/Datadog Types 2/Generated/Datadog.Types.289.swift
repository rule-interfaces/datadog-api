public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionWidgetYAxis: Hashable, Sendable, JSON.Coded {
        public var includeZero: Bool?
        public var label: String?
        public var max: String?
        public var min: String?
        public var scale: String?

        public init(includeZero: Bool? = nil, label: String? = nil, max: String? = nil, min: String? = nil, scale: String? = nil) {
            self.includeZero = includeZero
            self.label = label
            self.max = max
            self.min = min
            self.scale = scale
        }
    }
}
