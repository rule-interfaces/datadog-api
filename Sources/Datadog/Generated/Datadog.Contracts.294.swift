public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_8

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public struct State: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public var state: Datadog.Path.V1.SecurityAnalytics.Signal.State { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal.State {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        state: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.State,
        archiveComment: String? = nil,
        archiveReason: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.ArchiveReason? = nil,
        version: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.SuccessfulSignalUpdateResponse {
        try await self.contract.v1.securityAnalytics.signals.state.update(
            signalId: self.signalId,
            DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update(state: state, archiveComment: archiveComment, archiveReason: archiveReason, version: version)
        )
    }
}
