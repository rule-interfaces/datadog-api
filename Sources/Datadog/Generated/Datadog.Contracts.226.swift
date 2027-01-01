public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_13
public import Datadog_Types_14
public import Datadog_Types_2
public import Datadog_Types_7
public import Datadog_Types_9
public import IETF_RFC_3339

extension Datadog.Path.V1.Dashboard {
    public struct Public: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Dashboard {
    public var `public`: Datadog.Path.V1.Dashboard.Public { .init(contract: contract) }
}

extension Datadog.Path.V1.Dashboard.Public {
    public func create(
        dashboardId: String,
        dashboardType: DatadogContracts13.V1.Dashboard.Public.Request.Create.DashboardType,
        author: Datadog.SharedDashboardAuthor? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        embeddableDomains: [String]? = nil,
        expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        globalTime: Datadog.DashboardGlobalTime? = nil,
        globalTimeSelectableEnabled: Bool? = nil,
        invitees: [Datadog.SharedDashboardInviteesItems]? = nil,
        lastAccessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        publicUrl: String? = nil,
        selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]? = nil,
        shareList: [String]? = nil,
        shareType: DatadogContracts13.V1.Dashboard.Public.Request.Create.ShareType? = nil,
        status: DatadogContracts13.V1.Dashboard.Public.Request.Create.Status? = nil,
        title: String? = nil,
        token: String? = nil,
        viewingPreferences: Datadog.ViewingPreferences? = nil
    ) async throws(Datadog.Failure) -> Datadog.SharedDashboard {
        try await self.contract.v1.dashboard.`public`.create(
            DatadogContracts13.V1.Dashboard.Public.Request.Create(
                dashboardId: dashboardId,
                dashboardType: dashboardType,
                author: author,
                created: created,
                embeddableDomains: embeddableDomains,
                expiration: expiration,
                globalTime: globalTime,
                globalTimeSelectableEnabled: globalTimeSelectableEnabled,
                invitees: invitees,
                lastAccessed: lastAccessed,
                publicUrl: publicUrl,
                selectableTemplateVars: selectableTemplateVars,
                shareList: shareList,
                shareType: shareType,
                status: status,
                title: title,
                token: token,
                viewingPreferences: viewingPreferences
            )
        )
    }
}
