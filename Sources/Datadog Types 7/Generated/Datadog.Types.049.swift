import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDependenciesRequestAttributes: Hashable, Sendable, JSON.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]

        public init(datasetIds: [String]) {
            self.datasetIds = datasetIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetsListMeta: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64

        public init(totalCount: Int64) {
            self.totalCount = totalCount
        }
    }
}
