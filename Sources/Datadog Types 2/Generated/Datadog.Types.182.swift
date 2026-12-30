public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoverageSummaryFlagStats: Hashable, Sendable, JSON.Coded {
        public var patchCoverage: Double?
        public var totalCoverage: Double?

        public init(patchCoverage: Double? = nil, totalCoverage: Double? = nil) {
            self.patchCoverage = patchCoverage
            self.totalCoverage = totalCoverage
        }
    }
}
