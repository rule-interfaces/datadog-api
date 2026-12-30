public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionWidgetXAxis: Hashable, Sendable, JSON.Coded {
        public var includeZero: Bool?
        public var max: String?
        public var min: String?
        public var numBuckets: Int64?
        public var scale: String?

        public init(includeZero: Bool? = nil, max: String? = nil, min: String? = nil, numBuckets: Int64? = nil, scale: String? = nil) {
            self.includeZero = includeZero
            self.max = max
            self.min = min
            self.numBuckets = numBuckets
            self.scale = scale
        }
    }
}
