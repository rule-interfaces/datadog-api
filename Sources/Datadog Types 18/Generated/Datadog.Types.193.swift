import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nebius-cloud-cost-collection")
        public var nebiusCloudCostCollection: Datadog.NebiusCloudCostCollectionIntegrationDataflowResponse?
        @Named("nebius-cloud-logs")
        public var nebiusCloudLogs: Datadog.NebiusCloudLogsIntegrationDataflowResponse?
        @Named("nebius-cloud-resources")
        public var nebiusCloudResources: Datadog.NebiusCloudResourcesIntegrationDataflowResponse?
        @Named("nebius-cloud-service-quota-collection")
        public var nebiusCloudServiceQuotaCollection: Datadog.NebiusCloudServiceQuotaCollectionIntegrationDataflowResponse?

        public init(
            nebiusCloudCostCollection: Datadog.NebiusCloudCostCollectionIntegrationDataflowResponse? = nil,
            nebiusCloudLogs: Datadog.NebiusCloudLogsIntegrationDataflowResponse? = nil,
            nebiusCloudResources: Datadog.NebiusCloudResourcesIntegrationDataflowResponse? = nil,
            nebiusCloudServiceQuotaCollection: Datadog.NebiusCloudServiceQuotaCollectionIntegrationDataflowResponse? = nil
        ) {
            self.nebiusCloudCostCollection = nebiusCloudCostCollection
            self.nebiusCloudLogs = nebiusCloudLogs
            self.nebiusCloudResources = nebiusCloudResources
            self.nebiusCloudServiceQuotaCollection = nebiusCloudServiceQuotaCollection
        }
    }
}
