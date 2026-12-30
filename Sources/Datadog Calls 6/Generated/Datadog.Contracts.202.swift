public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_15
public import Datadog_Types_22

extension Datadog.Path.V1.Synthetics.Tests.Trigger {
    public struct Ci: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics.Tests.Trigger {
    public var ci: Datadog.Path.V1.Synthetics.Tests.Trigger.Ci { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Tests.Trigger.Ci {
    public func create(tests: [Datadog.SyntheticsCITest]? = nil) async throws(Datadog.Failure) -> Datadog.SyntheticsTriggerCITestsResponse {
        try await self.contract.v1.synthetics.tests.trigger.ci.create(DatadogContracts23.V1.Synthetics.Tests.Trigger.Ci.Request.Create(tests: tests))
    }
}
