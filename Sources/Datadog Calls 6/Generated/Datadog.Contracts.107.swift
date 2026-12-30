public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_22
public import Datadog_Types_14
public import Datadog_Types_2
public import Datadog_Types_7
public import Datadog_Types_9
public import IETF_RFC_3339

extension Datadog.Path.V1.Dashboard {
    public struct Share: Sendable {
        package let contract: DatadogContracts.API
        package let token: String
    }
}

extension Datadog.Path.V1.Dashboard {
    public func share(_ token: String) -> Datadog.Path.V1.Dashboard.Share { .init(contract: contract, token: token) }
}

extension Datadog.Path.V1.Dashboard.Share {
    public func get() async throws(Datadog.Failure) -> Datadog.SharedDashboard { try await self.contract.v1.dashboard.`public`.get(token: self.token) }

    public func update(
        embeddableDomains: [String]? = nil,
        expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        globalTime: Datadog.SharedDashboardUpdateRequestGlobalTime? = nil,
        globalTimeSelectableEnabled: Bool? = nil,
        invitees: [Datadog.SharedDashboardInviteesItems]? = nil,
        selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]? = nil,
        shareList: [String]? = nil,
        shareType: DatadogContracts22.V1.Dashboard.Public.Request.Update.ShareType? = nil,
        status: DatadogContracts22.V1.Dashboard.Public.Request.Update.Status? = nil,
        title: String? = nil,
        viewingPreferences: Datadog.ViewingPreferences? = nil
    ) async throws(Datadog.Failure) -> Datadog.SharedDashboard {
        try await self.contract.v1.dashboard.`public`.update(
            token: self.token,
            DatadogContracts22.V1.Dashboard.Public.Request.Update(
                embeddableDomains: embeddableDomains,
                expiration: expiration,
                globalTime: globalTime,
                globalTimeSelectableEnabled: globalTimeSelectableEnabled,
                invitees: invitees,
                selectableTemplateVars: selectableTemplateVars,
                shareList: shareList,
                shareType: shareType,
                status: status,
                title: title,
                viewingPreferences: viewingPreferences
            )
        )
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.DeleteSharedDashboardResponse { try await self.contract.v1.dashboard.`public`.delete(token: self.token) }
}
