public import Datadog_Calls_1
import Datadog_Contracts_14

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var search: Datadog.Path.V1.Synthetics.Tests.Search { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Search {
    public func callAsFunction(
        text: String? = nil,
        includeFullConfig: Bool? = nil,
        facetsOnly: Bool? = nil,
        start: Int64? = nil,
        count: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsListTestsResponse {
        try await self.contract.v1.synthetics.tests.search(
            DatadogContracts14.V1.Synthetics.Tests.Search.RequestValues.CallAsFunctionQuery(
                text: text,
                includeFullConfig: includeFullConfig,
                facetsOnly: facetsOnly,
                start: start,
                count: count,
                sort: sort
            )
        )
    }
}
