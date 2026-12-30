import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticCloudIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("elastic-cloud-detailed-index-stats")
        public var elasticCloudDetailedIndexStats: Datadog.ElasticCloudDetailedIndexStatsIntegrationDataflowRequest?
        @Named("elastic-cloud-index-stats")
        public var elasticCloudIndexStats: Datadog.ElasticCloudIndexStatsIntegrationDataflowRequest?
        @Named("elastic-cloud-pending-task-stats")
        public var elasticCloudPendingTaskStats: Datadog.ElasticCloudPendingTaskStatsIntegrationDataflowRequest?
        @Named("elastic-cloud-primary-shard-graceful-timeout")
        public var elasticCloudPrimaryShardGracefulTimeout: Datadog.ElasticCloudPrimaryShardGracefulTimeoutIntegrationDataflowRequest?
        @Named("elastic-cloud-primary-shard-stats")
        public var elasticCloudPrimaryShardStats: Datadog.ElasticCloudPrimaryShardStatsIntegrationDataflowRequest?
        @Named("elastic-cloud-shard-allocation-stats")
        public var elasticCloudShardAllocationStats: Datadog.ElasticCloudShardAllocationStatsIntegrationDataflowRequest?
        @Named("elastic-cloud-slm-stats")
        public var elasticCloudSlmStats: Datadog.ElasticCloudSlmStatsIntegrationDataflowRequest?

        public init(
            elasticCloudDetailedIndexStats: Datadog.ElasticCloudDetailedIndexStatsIntegrationDataflowRequest? = nil,
            elasticCloudIndexStats: Datadog.ElasticCloudIndexStatsIntegrationDataflowRequest? = nil,
            elasticCloudPendingTaskStats: Datadog.ElasticCloudPendingTaskStatsIntegrationDataflowRequest? = nil,
            elasticCloudPrimaryShardGracefulTimeout: Datadog.ElasticCloudPrimaryShardGracefulTimeoutIntegrationDataflowRequest? = nil,
            elasticCloudPrimaryShardStats: Datadog.ElasticCloudPrimaryShardStatsIntegrationDataflowRequest? = nil,
            elasticCloudShardAllocationStats: Datadog.ElasticCloudShardAllocationStatsIntegrationDataflowRequest? = nil,
            elasticCloudSlmStats: Datadog.ElasticCloudSlmStatsIntegrationDataflowRequest? = nil
        ) {
            self.elasticCloudDetailedIndexStats = elasticCloudDetailedIndexStats
            self.elasticCloudIndexStats = elasticCloudIndexStats
            self.elasticCloudPendingTaskStats = elasticCloudPendingTaskStats
            self.elasticCloudPrimaryShardGracefulTimeout = elasticCloudPrimaryShardGracefulTimeout
            self.elasticCloudPrimaryShardStats = elasticCloudPrimaryShardStats
            self.elasticCloudShardAllocationStats = elasticCloudShardAllocationStats
            self.elasticCloudSlmStats = elasticCloudSlmStats
        }
    }
}
