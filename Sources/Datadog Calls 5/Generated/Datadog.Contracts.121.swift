public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_19

extension Datadog.Path.V2.Tags.Enrichment {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Tags.Enrichment {
    public var status: Datadog.Path.V2.Tags.Enrichment.Status { .init(contract: contract) }
}

extension Datadog.Path.V2.Tags.Enrichment.Status {
    public func list() async throws(Datadog.Failure) -> Datadog.RulesetStatusRespArray { try await self.contract.v2.tags.enrichment.status.list() }
}
