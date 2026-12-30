public import Datadog_Calls_1
import Datadog_Contracts_23

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item {
    public struct Result: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
        package let resultId: String
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item {
    public func result(_ resultId: String) -> Datadog.Path.V1.Synthetics.Tests.Browser.Item.Result { .init(contract: contract, publicId: publicId, resultId: resultId) }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item.Result {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsBrowserTestResultFull {
        try await self.contract.v1.synthetics.tests.browser.results.get(publicId: self.publicId, resultId: self.resultId)
    }
}
