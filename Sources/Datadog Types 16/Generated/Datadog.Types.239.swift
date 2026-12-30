import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("databricks-cloud-cost-metrics")
        public var databricksCloudCostMetrics: Datadog.DatabricksCloudCostMetricsIntegrationDataflowRequest?
        @Named("databricks-data-observability-jobs-monitoring")
        public var databricksDataObservabilityJobsMonitoring: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowRequest?
        @Named("databricks-data-observability-quality-monitoring")
        public var databricksDataObservabilityQualityMonitoring: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowRequest?
        @Named("databricks-model-serving-metrics")
        public var databricksModelServingMetrics: Datadog.DatabricksModelServingMetricsIntegrationDataflowRequest?

        public init(
            databricksCloudCostMetrics: Datadog.DatabricksCloudCostMetricsIntegrationDataflowRequest? = nil,
            databricksDataObservabilityJobsMonitoring: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowRequest? = nil,
            databricksDataObservabilityQualityMonitoring: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowRequest? = nil,
            databricksModelServingMetrics: Datadog.DatabricksModelServingMetricsIntegrationDataflowRequest? = nil
        ) {
            self.databricksCloudCostMetrics = databricksCloudCostMetrics
            self.databricksDataObservabilityJobsMonitoring = databricksDataObservabilityJobsMonitoring
            self.databricksDataObservabilityQualityMonitoring = databricksDataObservabilityQualityMonitoring
            self.databricksModelServingMetrics = databricksModelServingMetrics
        }
    }
}
