public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2.Test.FlakyTestManagement {
    public struct Tests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Test.FlakyTestManagement {
    public var tests: Datadog.Path.V2.Test.FlakyTestManagement.Tests { .init(contract: contract) }
}

extension Datadog.Path.V2.Test.FlakyTestManagement.Tests {
    public func create(data: Datadog.FlakyTestsSearchRequestData? = nil) async throws(Datadog.Failure) -> Datadog.FlakyTestsSearchResponse {
        try await self.contract.v2.test.flakyTestManagement.tests.create(DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Create(data: data))
    }

    public func update(data: Datadog.UpdateFlakyTestsRequestData) async throws(Datadog.Failure) -> Datadog.UpdateFlakyTestsResponse {
        try await self.contract.v2.test.flakyTestManagement.tests.update(DatadogContracts13.V2.Test.FlakyTestManagement.Tests.Request.Update(data: data))
    }
}
