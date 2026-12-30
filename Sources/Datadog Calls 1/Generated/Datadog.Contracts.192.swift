import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_18

extension Datadog.Path.V2.Cost {
    public struct OciConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var ociConfig: Datadog.Path.V2.Cost.OciConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.OciConfig {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.OCIConfigsResponse { try await self.contract.v2.cost.ociConfig.list() }
}
