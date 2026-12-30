import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("github-cloud-cost-metrics")
        public var githubCloudCostMetrics: Datadog.GitHubCostsCloudCostMetricsIntegrationDataflowResponse?

        public init(githubCloudCostMetrics: Datadog.GitHubCostsCloudCostMetricsIntegrationDataflowResponse? = nil) {
            self.githubCloudCostMetrics = githubCloudCostMetrics
        }
    }
}
