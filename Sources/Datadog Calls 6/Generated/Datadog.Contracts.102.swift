public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_22
public import Datadog_Types_10
public import Datadog_Types_2
public import IETF_RFC_3339

extension Datadog.Path.V1 {
    public struct Dashboard: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var dashboard: Datadog.Path.V1.Dashboard { .init(contract: contract) }
}

extension Datadog.Path.V1.Dashboard {
    public func list(filterShared: Bool? = nil, filterDeleted: Bool? = nil, count: Int64? = nil, start: Int64? = nil) async throws(Datadog.Failure) -> Datadog.DashboardSummary {
        try await self.contract.v1.dashboard.list(DatadogContracts22.V1.Dashboard.Request.ListQuery(filterShared: filterShared, filterDeleted: filterDeleted, count: count, start: start))
    }

    public func create(
        layoutType: DatadogContracts22.V1.Dashboard.Request.Create.LayoutType,
        title: String,
        widgets: [Datadog.Widget],
        archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        authorHandle: String? = nil,
        authorName: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        defaultTimeframe: Datadog.DashboardDefaultTimeframeSetting? = nil,
        description: String? = nil,
        experienceType: DatadogContracts22.V1.Dashboard.Request.Create.ExperienceType? = nil,
        id: String? = nil,
        isReadOnly: Bool? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notifyList: [String]? = nil,
        reflowType: DatadogContracts22.V1.Dashboard.Request.Create.ReflowType? = nil,
        restrictedRoles: [String]? = nil,
        tabs: [Datadog.DashboardTab]? = nil,
        tags: [String]? = nil,
        templateVariablePresets: [Datadog.DashboardTemplateVariablePreset]? = nil,
        templateVariables: [Datadog.DashboardTemplateVariable]? = nil,
        url: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.Dashboard {
        try await self.contract.v1.dashboard.create(
            DatadogContracts22.V1.Dashboard.Request.Create(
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

    public func update(data: [Datadog.DashboardBulkActionData]) async throws(Datadog.Failure) {
        try await self.contract.v1.dashboard.update(DatadogContracts22.V1.Dashboard.Request.Update(data: data))
    }

    public func delete(data: [Datadog.DashboardBulkActionData]) async throws(Datadog.Failure) {
        try await self.contract.v1.dashboard.delete(DatadogContracts22.V1.Dashboard.Request.DeleteRequest(data: data))
    }
}
