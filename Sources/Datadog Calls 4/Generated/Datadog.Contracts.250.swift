public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public struct InvestigationQueries: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public var investigationQueries: Datadog.Path.V2.SecurityMonitoring.Signal.InvestigationQueries { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal.InvestigationQueries {
    public func list() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalSuggestedActionsResponse {
        try await self.contract.v2.securityMonitoring.signals.investigationQueries.list(signalId: self.signalId)
    }
}
