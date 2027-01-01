public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_22

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item {
    public var results: Datadog.Path.V1.Synthetics.Tests.Browser.Item.Results { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V1.Synthetics.Tests.Browser.Item.Results {
    public func get(fromTs: Int64? = nil, toTs: Int64? = nil, probeDc: [String]? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsGetBrowserTestLatestResultsResponse {
        try await self.contract.v1.synthetics.tests.browser.results.get(
            publicId: self.publicId,
            DatadogContracts14.V1.Synthetics.Tests.Browser.Results.Request.GetPublicIdQuery(fromTs: fromTs, toTs: toTs, probeDc: probeDc)
        )
    }
}
