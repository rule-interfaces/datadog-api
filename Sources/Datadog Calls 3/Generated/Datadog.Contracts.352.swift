public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics.Tests.Network {
    public struct Item: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Tests.Network {
    public func callAsFunction(_ publicId: String) -> Datadog.Path.V2.Synthetics.Tests.Network.Item { .init(contract: contract, publicId: publicId) }
}

extension Datadog.Path.V2.Synthetics.Tests.Network.Item {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse { try await self.contract.v2.synthetics.tests.network.get(publicId: self.publicId) }

    public func replace(data: Datadog.SyntheticsNetworkTestEdit) async throws(Datadog.Failure) -> Datadog.SyntheticsNetworkTestResponse {
        try await self.contract.v2.synthetics.tests.network.replace(publicId: self.publicId, DatadogContracts12.V2.Synthetics.Tests.Network.Request.Replace(data: data))
    }
}
