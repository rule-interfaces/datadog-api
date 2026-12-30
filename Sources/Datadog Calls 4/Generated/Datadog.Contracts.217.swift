public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping {
    public struct Strategy: Sendable {
        package let contract: DatadogContracts.API
        package let strategyId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping {
    public func strategy(_ strategyId: String) -> Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy { .init(contract: contract, strategyId: strategyId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy {
    public func get() async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.get(strategyId: self.strategyId)
    }

    public func update(data: Datadog.SignalGroupingStrategyUpdateData) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.update(
            strategyId: self.strategyId,
            DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.Update(data: data)
        )
    }

    public func delete(version: Int64) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.delete(
            strategyId: self.strategyId,
            DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Request.DeleteQuery(version: version)
        )
    }
}
