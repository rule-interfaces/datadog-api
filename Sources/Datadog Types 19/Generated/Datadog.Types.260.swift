import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("temporal-cloud-openmetrics-metrics")
        public var temporalCloudOpenmetricsMetrics: Datadog.TemporalCloudOpenMetricsMetricsIntegrationDataflowResponse?

        public init(temporalCloudOpenmetricsMetrics: Datadog.TemporalCloudOpenMetricsMetricsIntegrationDataflowResponse? = nil) {
            self.temporalCloudOpenmetricsMetrics = temporalCloudOpenmetricsMetrics
        }
    }
}
