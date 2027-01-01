public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmServerlessCoverageAnalysisAttributes: Hashable, Sendable, JSON.Coded {
        public var cwsCoverage: Datadog.CsmCoverageAnalysis?
        public var orgId: Int64?
        public var totalCoverage: Datadog.CsmCoverageAnalysis?

        public init(cwsCoverage: Datadog.CsmCoverageAnalysis? = nil, orgId: Int64? = nil, totalCoverage: Datadog.CsmCoverageAnalysis? = nil) {
            self.cwsCoverage = cwsCoverage
            self.orgId = orgId
            self.totalCoverage = totalCoverage
        }
    }
}
