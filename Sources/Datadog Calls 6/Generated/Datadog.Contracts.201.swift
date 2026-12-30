public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_15
public import Datadog_Types_22

extension Datadog.Path.V1.Synthetics.Tests {
    public struct Trigger: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests {
    public var trigger: Datadog.Path.V1.Synthetics.Tests.Trigger { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Trigger {
    public func callAsFunction(tests: [Datadog.SyntheticsTriggerTest]) async throws(Datadog.Failure) -> Datadog.SyntheticsTriggerCITestsResponse {
        try await self.contract.v1.synthetics.tests.trigger(DatadogContracts23.V1.Synthetics.Tests.Trigger.RequestValues.CallAsFunction(tests: tests))
    }
}
