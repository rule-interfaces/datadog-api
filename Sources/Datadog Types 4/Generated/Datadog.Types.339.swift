public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseNumericFacetDataAggregates: Hashable, Sendable, JSON.Coded {
        public var max: Double?
        public var min: Double?

        public init(max: Double? = nil, min: Double? = nil) {
            self.max = max
            self.min = min
        }
    }
}
