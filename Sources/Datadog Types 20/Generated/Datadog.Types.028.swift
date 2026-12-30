public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmServerlessCoverageAnalysisResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CsmServerlessCoverageAnalysisData?

        public init(data: Datadog.CsmServerlessCoverageAnalysisData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmHostFacetInfoResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CsmHostFacetInfoData

        public init(data: Datadog.CsmHostFacetInfoData) {
            self.data = data
        }
    }
}
