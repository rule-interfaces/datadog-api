public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_20

extension Datadog.Path.V2.Provider {
    public struct Deletion: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Provider {
    public var deletion: Datadog.Path.V2.Provider.Deletion { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Provider.Deletion {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayDeletionReviewResponse { try await self.contract.v2.providers.deletion.get(id: self.id) }

    public func delete(version: String) async throws(Datadog.Failure) {
        try await self.contract.v2.providers.deletion.delete(id: self.id, DatadogContracts16.V2.Providers.Deletion.Request.DeleteQuery(version: version))
    }
}
