public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_18
public import Datadog_Types_23

extension Datadog.Path.V2.Scorecard.Outcomes {
    public struct Batch: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Scorecard.Outcomes {
    public var batch: Datadog.Path.V2.Scorecard.Outcomes.Batch { .init(contract: contract) }
}

extension Datadog.Path.V2.Scorecard.Outcomes.Batch {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(data: Datadog.OutcomesBatchRequestData? = nil) async throws(Datadog.Failure) -> Datadog.OutcomesBatchResponse {
        try await self.contract.v2.scorecard.outcomes.batch.create(DatadogContracts18.V2.Scorecard.Outcomes.Batch.Request.Create(data: data))
    }
}
