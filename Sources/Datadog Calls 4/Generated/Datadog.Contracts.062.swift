public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_17

extension Datadog.Path.V2.Scorecard {
    public struct Campaigns: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard {
    public var campaigns: Datadog.Path.V2.Scorecard.Campaigns { .init(contract: contract) }
}

extension Datadog.Path.V2.Scorecard.Campaigns {
    public func list(
        pageLimit: Int64? = nil,
        pageOffset: Int64? = nil,
        filterCampaignName: String? = nil,
        filterCampaignStatus: String? = nil,
        filterCampaignOwner: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListCampaignsResponse {
        try await self.contract.v2.scorecard.campaigns.list(
            DatadogContracts18.V2.Scorecard.Campaigns.Request.ListQuery(
                pageLimit: pageLimit,
                pageOffset: pageOffset,
                filterCampaignName: filterCampaignName,
                filterCampaignStatus: filterCampaignStatus,
                filterCampaignOwner: filterCampaignOwner
            )
        )
    }

    public func create(data: Datadog.CreateCampaignRequestData) async throws(Datadog.Failure) -> Datadog.CampaignResponse {
        try await self.contract.v2.scorecard.campaigns.create(DatadogContracts18.V2.Scorecard.Campaigns.Request.Create(data: data))
    }
}
