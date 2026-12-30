import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("coreweave-cloud-logs")
        public var coreweaveCloudLogs: Datadog.CoreWeaveCloudLogsIntegrationDataflowResponse?
        @Named("coreweave-cloud-metrics")
        public var coreweaveCloudMetrics: Datadog.CoreWeaveCloudMetricsIntegrationDataflowResponse?

        public init(coreweaveCloudLogs: Datadog.CoreWeaveCloudLogsIntegrationDataflowResponse? = nil, coreweaveCloudMetrics: Datadog.CoreWeaveCloudMetricsIntegrationDataflowResponse? = nil) {
            self.coreweaveCloudLogs = coreweaveCloudLogs
            self.coreweaveCloudMetrics = coreweaveCloudMetrics
        }
    }
}
