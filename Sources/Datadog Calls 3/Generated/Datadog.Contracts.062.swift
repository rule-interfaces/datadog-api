public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_15
public import Datadog_Types_16

extension Datadog.Path.V2.Scorecard {
    public struct Campaign: Sendable {
        package let contract: DatadogContracts.API
        package let campaignId: String
    }
}

extension Datadog.Path.V2.Scorecard {
    public func campaign(_ campaignId: String) -> Datadog.Path.V2.Scorecard.Campaign { .init(contract: contract, campaignId: campaignId) }
}

extension Datadog.Path.V2.Scorecard.Campaign {
    public func get(include: String? = nil, includeMeta: Bool? = nil) async throws(Datadog.Failure) -> Datadog.CampaignResponse {
        try await self.contract.v2.scorecard.campaigns.get(campaignId: self.campaignId, DatadogContracts10.V2.Scorecard.Campaigns.Request.GetQuery(include: include, includeMeta: includeMeta))
    }

    public func replace(data: Datadog.UpdateCampaignRequestData) async throws(Datadog.Failure) -> Datadog.CampaignResponse {
        try await self.contract.v2.scorecard.campaigns.replace(campaignId: self.campaignId, DatadogContracts10.V2.Scorecard.Campaigns.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.scorecard.campaigns.delete(campaignId: self.campaignId) }
}
