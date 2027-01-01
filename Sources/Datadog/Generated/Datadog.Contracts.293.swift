public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_8

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public struct Assignee: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public var assignee: Datadog.Path.V1.SecurityAnalytics.Signal.Assignee { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal.Assignee {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(assignee: String, version: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SuccessfulSignalUpdateResponse {
        try await self.contract.v1.securityAnalytics.signals.assignee.update(
            signalId: self.signalId,
            DatadogContracts14.V1.SecurityAnalytics.Signals.Assignee.Request.Update(assignee: assignee, version: version)
        )
    }
}
