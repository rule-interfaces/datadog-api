public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmCloudAccountsCoverageAnalysisResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CsmCloudAccountsCoverageAnalysisData?

        public init(data: Datadog.CsmCloudAccountsCoverageAnalysisData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmHostsAndContainersCoverageAnalysisResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CsmHostsAndContainersCoverageAnalysisData?

        public init(data: Datadog.CsmHostsAndContainersCoverageAnalysisData? = nil) {
            self.data = data
        }
    }
}
