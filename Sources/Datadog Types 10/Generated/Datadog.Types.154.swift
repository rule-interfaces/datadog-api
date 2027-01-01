public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoverageSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var codeowners: [String: Datadog.CoverageSummaryCodeownerStats]?
        public var evaluatedFlagsCount: Int64?
        public var evaluatedReportsCount: Int64?
        public var flags: [String: Datadog.CoverageSummaryFlagStats]?
        public var patchCoverage: Double?
        public var services: [String: Datadog.CoverageSummaryServiceStats]?
        public var totalCoverage: Double?

        public init(
            codeowners: [String: Datadog.CoverageSummaryCodeownerStats]? = nil,
            evaluatedFlagsCount: Int64? = nil,
            evaluatedReportsCount: Int64? = nil,
            flags: [String: Datadog.CoverageSummaryFlagStats]? = nil,
            patchCoverage: Double? = nil,
            services: [String: Datadog.CoverageSummaryServiceStats]? = nil,
            totalCoverage: Double? = nil
        ) {
            self.codeowners = codeowners
            self.evaluatedFlagsCount = evaluatedFlagsCount
            self.evaluatedReportsCount = evaluatedReportsCount
            self.flags = flags
            self.patchCoverage = patchCoverage
            self.services = services
            self.totalCoverage = totalCoverage
        }
    }
}
