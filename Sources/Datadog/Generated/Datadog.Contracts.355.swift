public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V1.SloStep {
    public struct History: Sendable {
        package let contract: DatadogContracts.API
        package let sloId: String
    }
}

extension Datadog.Path.V1.SloStep {
    public var history: Datadog.Path.V1.SloStep.History { .init(contract: contract, sloId: sloId) }
}

extension Datadog.Path.V1.SloStep.History {
    public func get(fromTs: Int64, toTs: Int64, target: Double? = nil, applyCorrection: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SLOHistoryResponse {
        try await self.contract.v1.slo.history.get(sloId: self.sloId, DatadogContracts14.V1.Slo.History.Request.GetQuery(fromTs: fromTs, toTs: toTs, target: target, applyCorrection: applyCorrection))
    }
}
