public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Governance {
    public struct TelemetryQuotas: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var telemetryQuotas: Datadog.Path.V2.Governance.TelemetryQuotas { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.TelemetryQuotas {
    public func list() async throws(Datadog.Failure) -> Datadog.TelemetryQuotasResponse { try await self.contract.v2.governance.telemetryQuotas.list() }

    public func create(data: Datadog.TelemetryQuotaCreateData) async throws(Datadog.Failure) -> Datadog.TelemetryQuotaResponse {
        try await self.contract.v2.governance.telemetryQuotas.create(DatadogContracts9.V2.Governance.TelemetryQuotas.Request.Create(data: data))
    }
}
