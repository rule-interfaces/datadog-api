public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V1.Slo {
    public struct SloCorrection: Sendable {
        package let contract: DatadogContracts.API
        package let sloCorrectionId: String
    }
}

extension Datadog.Path.V1.Slo {
    public func sloCorrection(_ sloCorrectionId: String) -> Datadog.Path.V1.Slo.SloCorrection { .init(contract: contract, sloCorrectionId: sloCorrectionId) }
}

extension Datadog.Path.V1.Slo.SloCorrection {
    public func get() async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse { try await self.contract.v1.slo.correction.get(sloCorrectionId: self.sloCorrectionId) }

    public func update(data: Datadog.SLOCorrectionUpdateData? = nil) async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse {
        try await self.contract.v1.slo.correction.update(sloCorrectionId: self.sloCorrectionId, DatadogContracts14.V1.Slo.Correction.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.slo.correction.delete(sloCorrectionId: self.sloCorrectionId) }
}
