public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_2
public import IETF_RFC_3339

extension Datadog.Path.V1 {
    public struct DashboardStep: Sendable {
        package let contract: DatadogContracts.API
        package let dashboardId: String
    }
}

extension Datadog.Path.V1 {
    public func dashboard(_ dashboardId: String) -> Datadog.Path.V1.DashboardStep { .init(contract: contract, dashboardId: dashboardId) }
}

extension Datadog.Path.V1.DashboardStep {
    public func get() async throws(Datadog.Failure) -> Datadog.Dashboard { try await self.contract.v1.dashboard.get(dashboardId: self.dashboardId) }

    public func replace(
        layoutType: DatadogContracts13.V1.Dashboard.Request.Replace.LayoutType,
        title: String,
        widgets: [Datadog.Widget],
        archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        authorHandle: String? = nil,
        authorName: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting? = nil,
        description: String? = nil,
        experienceType: DatadogContracts13.V1.Dashboard.Request.Replace.ExperienceType? = nil,
        id: String? = nil,
        isReadOnly: Bool? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notifyList: [String]? = nil,
        reflowType: DatadogContracts13.V1.Dashboard.Request.Replace.ReflowType? = nil,
        restrictedRoles: [String]? = nil,
        tabs: [Datadog.DashboardTab]? = nil,
        tags: [String]? = nil,
        templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]? = nil,
        templateVariables: [Datadog.DashboardTemplateVariable]? = nil,
        url: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.Dashboard {
        try await self.contract.v1.dashboard.replace(
            dashboardId: self.dashboardId,
            DatadogContracts13.V1.Dashboard.Request.Replace(
                layoutType: layoutType,
                title: title,
                widgets: widgets,
                archivedAt: archivedAt,
                authorHandle: authorHandle,
                authorName: authorName,
                createdAt: createdAt,
                defaultTimeframe: defaultTimeframe,
                description: description,
                experienceType: experienceType,
                id: id,
                isReadOnly: isReadOnly,
                modifiedAt: modifiedAt,
                notifyList: notifyList,
                reflowType: reflowType,
                restrictedRoles: restrictedRoles,
                tabs: tabs,
                tags: tags,
                templateVariablePresets: templateVariablePresets,
                templateVariables: templateVariables,
                url: url
            )
        )
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.DashboardDeleteResponse { try await self.contract.v1.dashboard.delete(dashboardId: self.dashboardId) }
}
