public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V1.Slo {
    public struct Correction: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Slo {
    public var correction: Datadog.Path.V1.Slo.Correction { .init(contract: contract) }
}

extension Datadog.Path.V1.Slo.Correction {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SLOCorrectionListResponse {
        try await self.contract.v1.slo.correction.list(DatadogContracts23.V1.Slo.Correction.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(data: Datadog.SLOCorrectionCreateData? = nil) async throws(Datadog.Failure) -> Datadog.SLOCorrectionResponse {
        try await self.contract.v1.slo.correction.create(DatadogContracts23.V1.Slo.Correction.Request.Create(data: data))
    }
}
