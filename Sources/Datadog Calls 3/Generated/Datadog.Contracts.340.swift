public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Synthetics {
    public struct Suites: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics {
    public var suites: Datadog.Path.V2.Synthetics.Suites { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Suites {
    public func create(data: Datadog.SuiteCreateEdit) async throws(Datadog.Failure) -> Datadog.SyntheticsSuiteResponse {
        try await self.contract.v2.synthetics.suites.create(DatadogContracts12.V2.Synthetics.Suites.Request.Create(data: data))
    }
}
