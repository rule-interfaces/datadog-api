import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("elastic-cloud-detailed-index-stats")
        public var elasticCloudDetailedIndexStats: Datadog.ElasticCloudDetailedIndexStatsIntegrationDataflowResponse?
        @Named("elastic-cloud-index-stats")
        public var elasticCloudIndexStats: Datadog.ElasticCloudIndexStatsIntegrationDataflowResponse?
        @Named("elastic-cloud-metrics")
        public var elasticCloudMetrics: Datadog.ElasticCloudMetricsIntegrationDataflowResponse?
        @Named("elastic-cloud-pending-task-stats")
        public var elasticCloudPendingTaskStats: Datadog.ElasticCloudPendingTaskStatsIntegrationDataflowResponse?
        @Named("elastic-cloud-primary-shard-graceful-timeout")
        public var elasticCloudPrimaryShardGracefulTimeout: Datadog.ElasticCloudPrimaryShardGracefulTimeoutIntegrationDataflowResponse?
        @Named("elastic-cloud-primary-shard-stats")
        public var elasticCloudPrimaryShardStats: Datadog.ElasticCloudPrimaryShardStatsIntegrationDataflowResponse?
        @Named("elastic-cloud-shard-allocation-stats")
        public var elasticCloudShardAllocationStats: Datadog.ElasticCloudShardAllocationStatsIntegrationDataflowResponse?
        @Named("elastic-cloud-slm-stats")
        public var elasticCloudSlmStats: Datadog.ElasticCloudSlmStatsIntegrationDataflowResponse?

        public init(
            elasticCloudDetailedIndexStats: Datadog.ElasticCloudDetailedIndexStatsIntegrationDataflowResponse? = nil,
            elasticCloudIndexStats: Datadog.ElasticCloudIndexStatsIntegrationDataflowResponse? = nil,
            elasticCloudMetrics: Datadog.ElasticCloudMetricsIntegrationDataflowResponse? = nil,
            elasticCloudPendingTaskStats: Datadog.ElasticCloudPendingTaskStatsIntegrationDataflowResponse? = nil,
            elasticCloudPrimaryShardGracefulTimeout: Datadog.ElasticCloudPrimaryShardGracefulTimeoutIntegrationDataflowResponse? = nil,
            elasticCloudPrimaryShardStats: Datadog.ElasticCloudPrimaryShardStatsIntegrationDataflowResponse? = nil,
            elasticCloudShardAllocationStats: Datadog.ElasticCloudShardAllocationStatsIntegrationDataflowResponse? = nil,
            elasticCloudSlmStats: Datadog.ElasticCloudSlmStatsIntegrationDataflowResponse? = nil
        ) {
            self.elasticCloudDetailedIndexStats = elasticCloudDetailedIndexStats
            self.elasticCloudIndexStats = elasticCloudIndexStats
            self.elasticCloudMetrics = elasticCloudMetrics
            self.elasticCloudPendingTaskStats = elasticCloudPendingTaskStats
            self.elasticCloudPrimaryShardGracefulTimeout = elasticCloudPrimaryShardGracefulTimeout
            self.elasticCloudPrimaryShardStats = elasticCloudPrimaryShardStats
            self.elasticCloudShardAllocationStats = elasticCloudShardAllocationStats
            self.elasticCloudSlmStats = elasticCloudSlmStats
        }
    }
}
