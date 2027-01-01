public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Tags {
    public struct Enrichment: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Tags {
    public var enrichment: Datadog.Path.V2.Tags.Enrichment { .init(contract: contract) }
}

extension Datadog.Path.V2.Tags.Enrichment {
    public func list() async throws(Datadog.Failure) -> Datadog.RulesetRespArray { try await self.contract.v2.tags.enrichment.list() }

    public func create(data: Datadog.CreateRulesetRequestData? = nil) async throws(Datadog.Failure) -> Datadog.RulesetResp {
        try await self.contract.v2.tags.enrichment.create(DatadogContracts12.V2.Tags.Enrichment.Request.Create(data: data))
    }
}
