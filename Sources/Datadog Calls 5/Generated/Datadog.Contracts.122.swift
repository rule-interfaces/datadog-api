public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Tags.Enrichment {
    public struct ValidateQuery: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Tags.Enrichment {
    public var validateQuery: Datadog.Path.V2.Tags.Enrichment.ValidateQuery { .init(contract: contract) }
}

extension Datadog.Path.V2.Tags.Enrichment.ValidateQuery {
    public func callAsFunction(data: Datadog.RulesValidateQueryRequestData? = nil) async throws(Datadog.Failure) -> Datadog.RulesValidateQueryResponse {
        try await self.contract.v2.tags.enrichment.validateQuery(DatadogContracts20.V2.Tags.Enrichment.ValidateQuery.RequestValues.CallAsFunction(data: data))
    }
}
