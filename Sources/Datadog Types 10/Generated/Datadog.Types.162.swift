public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmHostsAndContainersCoverageAnalysisAttributes: Hashable, Sendable, JSON.Coded {
        public var cspmCoverage: Datadog.CsmCoverageAnalysis?
        public var cwsCoverage: Datadog.CsmCoverageAnalysis?
        public var orgId: Int64?
        public var totalCoverage: Datadog.CsmCoverageAnalysis?
        public var vmCoverage: Datadog.CsmCoverageAnalysis?

        public init(
            cspmCoverage: Datadog.CsmCoverageAnalysis? = nil,
            cwsCoverage: Datadog.CsmCoverageAnalysis? = nil,
            orgId: Int64? = nil,
            totalCoverage: Datadog.CsmCoverageAnalysis? = nil,
            vmCoverage: Datadog.CsmCoverageAnalysis? = nil
        ) {
            self.cspmCoverage = cspmCoverage
            self.cwsCoverage = cwsCoverage
            self.orgId = orgId
            self.totalCoverage = totalCoverage
            self.vmCoverage = vmCoverage
        }
    }
}
