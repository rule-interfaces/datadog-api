public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoverageSummaryCodeownerStats: Hashable, Sendable, JSON.Coded {
        public var evaluatedFlagsCount: Int64?
        public var evaluatedReportsCount: Int64?
        public var patchCoverage: Double?
        public var totalCoverage: Double?

        public init(evaluatedFlagsCount: Int64? = nil, evaluatedReportsCount: Int64? = nil, patchCoverage: Double? = nil, totalCoverage: Double? = nil) {
            self.evaluatedFlagsCount = evaluatedFlagsCount
            self.evaluatedReportsCount = evaluatedReportsCount
            self.patchCoverage = patchCoverage
            self.totalCoverage = totalCoverage
        }
    }
}
