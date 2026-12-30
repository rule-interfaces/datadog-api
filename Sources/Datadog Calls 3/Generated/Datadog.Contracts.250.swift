public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_16
public import Datadog_Types_22

extension Datadog.Path.V2 {
    public struct Providers: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var providers: Datadog.Path.V2.Providers { .init(contract: contract) }
}

extension Datadog.Path.V2.Providers {
    public func list() async throws(Datadog.Failure) -> Datadog.AiGatewayProviderListResponse { try await self.contract.v2.providers.list() }

    public func create(data: Datadog.AiGatewayProviderCreateData) async throws(Datadog.Failure) -> Datadog.AiGatewayProviderResponse {
        try await self.contract.v2.providers.create(DatadogContracts16.V2.Providers.Request.Create(data: data))
    }
}
