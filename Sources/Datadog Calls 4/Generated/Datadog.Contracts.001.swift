public import Datadog_Calls_1
public import Datadog_Calls_3
public import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_23

extension Datadog.Path.V2.Rum {
    public struct Applications: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var applications: Datadog.Path.V2.Rum.Applications { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Applications {
    public func list(
        filterRumEnabled: Bool? = nil,
        filterProductAnalyticsEnabled: Bool? = nil,
        filterErrorFocusedModeEnabled: Bool? = nil,
        filterRemoteConfigEnabled: Bool? = nil,
        filterRumEventProcessingState: DatadogContracts18.V2.Rum.Applications.Request.ListQuery.FilterRumEventProcessingState? = nil,
        filterProductAnalyticsRetentionState: DatadogContracts18.V2.Rum.Applications.Request.ListQuery.FilterProductAnalyticsRetentionState? = nil
    ) async throws(Datadog.Failure) -> Datadog.RUMApplicationsResponse {
        try await self.contract.v2.rum.applications.list(
            DatadogContracts18.V2.Rum.Applications.Request.ListQuery(
                filterRumEnabled: filterRumEnabled,
                filterProductAnalyticsEnabled: filterProductAnalyticsEnabled,
                filterErrorFocusedModeEnabled: filterErrorFocusedModeEnabled,
                filterRemoteConfigEnabled: filterRemoteConfigEnabled,
                filterRumEventProcessingState: filterRumEventProcessingState,
                filterProductAnalyticsRetentionState: filterProductAnalyticsRetentionState
            )
        )
    }

    public func create(data: Datadog.RUMApplicationCreate) async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse {
        try await self.contract.v2.rum.applications.create(DatadogContracts18.V2.Rum.Applications.Request.Create(data: data))
    }
}
