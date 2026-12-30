import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("nebius-cloud-cost-collection")
        public var nebiusCloudCostCollection: Datadog.NebiusCloudCostCollectionIntegrationDataflowRequest?
        @Named("nebius-cloud-logs")
        public var nebiusCloudLogs: Datadog.NebiusCloudLogsIntegrationDataflowRequest?
        @Named("nebius-cloud-resources")
        public var nebiusCloudResources: Datadog.NebiusCloudResourcesIntegrationDataflowRequest?
        @Named("nebius-cloud-service-quota-collection")
        public var nebiusCloudServiceQuotaCollection: Datadog.NebiusCloudServiceQuotaCollectionIntegrationDataflowRequest?

        public init(
            nebiusCloudCostCollection: Datadog.NebiusCloudCostCollectionIntegrationDataflowRequest? = nil,
            nebiusCloudLogs: Datadog.NebiusCloudLogsIntegrationDataflowRequest? = nil,
            nebiusCloudResources: Datadog.NebiusCloudResourcesIntegrationDataflowRequest? = nil,
            nebiusCloudServiceQuotaCollection: Datadog.NebiusCloudServiceQuotaCollectionIntegrationDataflowRequest? = nil
        ) {
            self.nebiusCloudCostCollection = nebiusCloudCostCollection
            self.nebiusCloudLogs = nebiusCloudLogs
            self.nebiusCloudResources = nebiusCloudResources
            self.nebiusCloudServiceQuotaCollection = nebiusCloudServiceQuotaCollection
        }
    }
}
