public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsAggregate: Hashable, Sendable, JSON.Coded {
        public var compute: [Datadog.LLMObsExperimentationAnalyticsCompute]
        public var indexes: [String]
        public var search: Datadog.LLMObsExperimentationAnalyticsSearch
        public var datasetVersion: Int64?
        public var groupBy: [Datadog.LLMObsExperimentationAnalyticsGroupBy]?
        public var limit: Int32?
        public var time: Datadog.LLMObsExperimentationAnalyticsTimeRange?

        public init(
            compute: [Datadog.LLMObsExperimentationAnalyticsCompute],
            indexes: [String],
            search: Datadog.LLMObsExperimentationAnalyticsSearch,
            datasetVersion: Int64? = nil,
            groupBy: [Datadog.LLMObsExperimentationAnalyticsGroupBy]? = nil,
            limit: Int32? = nil,
            time: Datadog.LLMObsExperimentationAnalyticsTimeRange? = nil
        ) {
            self.compute = compute
            self.indexes = indexes
            self.search = search
            self.datasetVersion = datasetVersion
            self.groupBy = groupBy
            self.limit = limit
            self.time = time
        }
    }
}
