public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19

extension Datadog.Path.V2.SiemHistoricalDetections {
    public struct Histsignal: Sendable {
        package let contract: DatadogContracts.API
        package let histsignalId: String
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections {
    public func histsignal(_ histsignalId: String) -> Datadog.Path.V2.SiemHistoricalDetections.Histsignal { .init(contract: contract, histsignalId: histsignalId) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Histsignal {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalResponse {
        try await self.contract.v2.siemHistoricalDetections.histsignals.get(histsignalId: self.histsignalId)
    }
}
