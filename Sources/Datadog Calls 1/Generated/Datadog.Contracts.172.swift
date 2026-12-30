import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.Cost.Budget {
    public struct CustomForecast: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost.Budget {
    public var customForecast: Datadog.Path.V2.Cost.Budget.CustomForecast { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.Budget.CustomForecast {
    public func replace(data: Datadog.CustomForecastUpsertRequestData) async throws(Datadog.Failure) -> Datadog.CustomForecastResponse {
        try await self.contract.v2.cost.budget.customForecast.replace(DatadogContracts6.V2.Cost.Budget.CustomForecast.Request.Replace(data: data))
    }
}
