public import Datadog_Calls_1
import Datadog_Contracts_20

extension Datadog.Path.V2.Synthetics.Tests.Browser.Item {
    public struct Result: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
        package let resultId: String
    }
}

extension Datadog.Path.V2.Synthetics.Tests.Browser.Item {
    public func result(_ resultId: String) -> Datadog.Path.V2.Synthetics.Tests.Browser.Item.Result { .init(contract: contract, publicId: publicId, resultId: resultId) }
}

extension Datadog.Path.V2.Synthetics.Tests.Browser.Item.Result {
    public func get(eventId: String? = nil, timestamp: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTestResultResponse {
        try await self.contract.v2.synthetics.tests.browser.results.get(
            publicId: self.publicId,
            resultId: self.resultId,
            DatadogContracts20.V2.Synthetics.Tests.Browser.Results.Request.GetQuery(eventId: eventId, timestamp: timestamp)
        )
    }
}
