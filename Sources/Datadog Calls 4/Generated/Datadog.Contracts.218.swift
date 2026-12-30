public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy {
    public struct Configuration: Sendable {
        package let contract: DatadogContracts.API
        package let strategyId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy {
    public var configuration: Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy.Configuration { .init(contract: contract, strategyId: strategyId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SignalGrouping.Strategy.Configuration {
    public func get() async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyConfigurationResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.configuration.get(strategyId: self.strategyId)
    }

    public func replace(data: Datadog.SignalGroupingStrategyConfigurationUpdateData) async throws(Datadog.Failure) -> Datadog.SignalGroupingStrategyConfigurationResponse {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.configuration.replace(
            strategyId: self.strategyId,
            DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.Replace(data: data)
        )
    }

    public func delete(version: Int64) async throws(Datadog.Failure) {
        try await self.contract.v2.securityMonitoring.signalGrouping.strategies.configuration.delete(
            strategyId: self.strategyId,
            DatadogContracts3.V2.SecurityMonitoring.SignalGrouping.Strategies.Configuration.Request.DeleteQuery(version: version)
        )
    }
}
