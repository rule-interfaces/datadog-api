public import Datadog_Calls_1
import Datadog_Contracts_20

extension Datadog.Path.V2.Synthetics.Tests {
    public struct PollResults: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Tests {
    public var pollResults: Datadog.Path.V2.Synthetics.Tests.PollResults { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Tests.PollResults {
    public func list(resultIds: String) async throws(Datadog.Failure) -> Datadog.SyntheticsPollTestResultsResponse {
        try await self.contract.v2.synthetics.tests.pollResults.list(DatadogContracts20.V2.Synthetics.Tests.PollResults.Request.ListQuery(resultIds: resultIds))
    }
}
