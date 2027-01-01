import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct AwsCurConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var awsCurConfig: Datadog.Path.V2.Cost.AwsCurConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.AwsCurConfig {
    public func list() async throws(Datadog.Failure) -> Datadog.AwsCURConfigsResponse { try await self.contract.v2.cost.awsCurConfig.list() }

    public func create(data: Datadog.AwsCURConfigPostData) async throws(Datadog.Failure) -> Datadog.AwsCurConfigResponse {
        try await self.contract.v2.cost.awsCurConfig.create(DatadogContracts2.V2.Cost.AwsCurConfig.Request.Create(data: data))
    }
}
