import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_6

extension Datadog.Path.V2.Apm.Config {
    public struct RetentionFiltersExecutionOrder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apm.Config {
    public var retentionFiltersExecutionOrder: Datadog.Path.V2.Apm.Config.RetentionFiltersExecutionOrder { .init(contract: contract) }
}

extension Datadog.Path.V2.Apm.Config.RetentionFiltersExecutionOrder {
    public func replace(data: [Datadog.RetentionFilterWithoutAttributes]) async throws(Datadog.Failure) {
        try await self.contract.v2.apm.config.retentionFiltersExecutionOrder.replace(DatadogContracts1.V2.Apm.Config.RetentionFiltersExecutionOrder.Request.Replace(data: data))
    }
}
