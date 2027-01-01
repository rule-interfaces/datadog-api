public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmCloudAccountsCoverageAnalysisAttributes: Hashable, Sendable, JSON.Coded {
        public var awsCoverage: Datadog.CsmCoverageAnalysis?
        public var azureCoverage: Datadog.CsmCoverageAnalysis?
        public var gcpCoverage: Datadog.CsmCoverageAnalysis?
        public var orgId: Int64?
        public var totalCoverage: Datadog.CsmCoverageAnalysis?

        public init(
            awsCoverage: Datadog.CsmCoverageAnalysis? = nil,
            azureCoverage: Datadog.CsmCoverageAnalysis? = nil,
            gcpCoverage: Datadog.CsmCoverageAnalysis? = nil,
            orgId: Int64? = nil,
            totalCoverage: Datadog.CsmCoverageAnalysis? = nil
        ) {
            self.awsCoverage = awsCoverage
            self.azureCoverage = azureCoverage
            self.gcpCoverage = gcpCoverage
            self.orgId = orgId
            self.totalCoverage = totalCoverage
        }
    }
}
