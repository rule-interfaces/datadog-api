public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_23

extension Datadog.Path.V1.Synthetics.Ci {
    public struct BatchStep: Sendable {
        package let contract: DatadogContracts.API
        package let batchId: String
    }
}

extension Datadog.Path.V1.Synthetics.Ci {
    public func batch(_ batchId: String) -> Datadog.Path.V1.Synthetics.Ci.BatchStep { .init(contract: contract, batchId: batchId) }
}

extension Datadog.Path.V1.Synthetics.Ci.BatchStep {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsBatchDetails { try await self.contract.v1.synthetics.ci.batch.get(batchId: self.batchId) }
}
