import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Cost {
    public struct Anomaly: Sendable {
        package let contract: DatadogContracts.API
        package let anomalyId: String
    }
}

extension Datadog.Path.V2.Cost {
    public func anomaly(_ anomalyId: String) -> Datadog.Path.V2.Cost.Anomaly { .init(contract: contract, anomalyId: anomalyId) }
}

extension Datadog.Path.V2.Cost.Anomaly {
    public func get() async throws(Datadog.Failure) -> Datadog.CostAnomalyResponse { try await self.contract.v2.cost.anomalies.get(anomalyId: self.anomalyId) }
}
