public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics.Tests {
    public struct Network: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Synthetics.Tests {
    public var network: Datadog.Path.V2.Synthetics.Tests.Network { .init(contract: contract) }
}

extension Datadog.Path.V2.Synthetics.Tests.Network {
    public func create(data: Datadog.SyntheticsNetworkTestEdit) async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse {
        try await self.contract.v2.synthetics.tests.network.create(DatadogContracts20.V2.Synthetics.Tests.Network.Request.Create(data: data))
    }
}
