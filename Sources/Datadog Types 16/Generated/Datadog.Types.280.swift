import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("databricks-cloud-cost-metrics")
        public var databricksCloudCostMetrics: Datadog.DatabricksCloudCostMetricsIntegrationDataflowResponse?
        @Named("databricks-data-observability-jobs-monitoring")
        public var databricksDataObservabilityJobsMonitoring: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowResponse?
        @Named("databricks-data-observability-quality-monitoring")
        public var databricksDataObservabilityQualityMonitoring: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowResponse?
        @Named("databricks-model-serving-metrics")
        public var databricksModelServingMetrics: Datadog.DatabricksModelServingMetricsIntegrationDataflowResponse?

        public init(
            databricksCloudCostMetrics: Datadog.DatabricksCloudCostMetricsIntegrationDataflowResponse? = nil,
            databricksDataObservabilityJobsMonitoring: Datadog.DatabricksDataObservabilityJobsMonitoringIntegrationDataflowResponse? = nil,
            databricksDataObservabilityQualityMonitoring: Datadog.DatabricksDataObservabilityQualityMonitoringIntegrationDataflowResponse? = nil,
            databricksModelServingMetrics: Datadog.DatabricksModelServingMetricsIntegrationDataflowResponse? = nil
        ) {
            self.databricksCloudCostMetrics = databricksCloudCostMetrics
            self.databricksDataObservabilityJobsMonitoring = databricksDataObservabilityJobsMonitoring
            self.databricksDataObservabilityQualityMonitoring = databricksDataObservabilityQualityMonitoring
            self.databricksModelServingMetrics = databricksModelServingMetrics
        }
    }
}
