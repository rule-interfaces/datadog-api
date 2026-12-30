public import Datadog_Calls_1
import Datadog_Contracts_15

extension Datadog.Path.V2 {
    public struct Models: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var models: Datadog.Path.V2.Models { .init(contract: contract) }
}

extension Datadog.Path.V2.Models {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayModelsByCanonicalListResponse { try await self.contract.v2.models.list() }
}
