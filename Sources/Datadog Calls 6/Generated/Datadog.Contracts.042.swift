public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22

extension Datadog.Path.V2.SloStep {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
        package let sloId: String
    }
}

extension Datadog.Path.V2.SloStep {
    public var status: Datadog.Path.V2.SloStep.Status { .init(contract: contract, sloId: sloId) }
}

extension Datadog.Path.V2.SloStep.Status {
    public func get(fromTs: Int64, toTs: Int64, disableCorrections: Bool? = nil) async throws(Datadog.Failure) -> Datadog.SloStatusResponse {
        try await self.contract.v2.slo.status.get(sloId: self.sloId, DatadogContracts19.V2.Slo.Status.Request.GetQuery(fromTs: fromTs, toTs: toTs, disableCorrections: disableCorrections))
    }
}
