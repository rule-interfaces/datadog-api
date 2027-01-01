public import Datadog_Calls_1
import Datadog_Contracts_12

extension Datadog.Path.V2.Synthetics.Test {
    public struct Result: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
        package let resultId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public func result(_ resultId: String) -> Datadog.Path.V2.Synthetics.Test.Result { .init(contract: contract, publicId: publicId, resultId: resultId) }
}

extension Datadog.Path.V2.Synthetics.Test.Result {
    public func get(eventId: String? = nil, timestamp: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTestResultResponse {
        try await self.contract.v2.synthetics.tests.results.get(
            publicId: self.publicId,
            resultId: self.resultId,
            DatadogContracts12.V2.Synthetics.Tests.Results.Request.GetQuery(eventId: eventId, timestamp: timestamp)
        )
    }
}
