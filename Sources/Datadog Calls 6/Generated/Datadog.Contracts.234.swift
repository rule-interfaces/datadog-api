public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_22

extension Datadog.Path.V1.SloStep {
    public struct Corrections: Sendable {
        package let contract: DatadogContracts.API
        package let sloId: String
    }
}

extension Datadog.Path.V1.SloStep {
    public var corrections: Datadog.Path.V1.SloStep.Corrections { .init(contract: contract, sloId: sloId) }
}

extension Datadog.Path.V1.SloStep.Corrections {
    public func list() async throws(Datadog.Failure) -> Datadog.SLOCorrectionListResponse { try await self.contract.v1.slo.corrections.list(sloId: self.sloId) }
}
