public import Datadog_Calls_1
public import Datadog_Contracts_21
public import Datadog_Types_16
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct ExperienceType: Sendable {
        package let contract: DatadogContracts.API
        package let experienceType: String
    }
}

extension Datadog.Path.V2 {
    public func experienceType(_ experienceType: String) -> Datadog.Path.V2.ExperienceType { .init(contract: contract, experienceType: experienceType) }
}

extension Datadog.Path.V2.ExperienceType {
    public func get(
        filterWidgetType: DatadogContracts21.V2.Widgets.Request.GetExperienceTypeQuery.FilterWidgetType? = nil,
        filterCreatorHandle: String? = nil,
        filterIsFavorited: Bool? = nil,
        filterTitle: String? = nil,
        filterTags: String? = nil,
        sort: String? = nil,
        pageNumber: Int64? = nil,
        pageSize: Int64? = nil
    ) async throws(Datadog.Failure) -> Datadog.WidgetListResponse {
        try await self.contract.v2.widgets.get(
            experienceType: self.experienceType,
            DatadogContracts21.V2.Widgets.Request.GetExperienceTypeQuery(
                filterWidgetType: filterWidgetType,
                filterCreatorHandle: filterCreatorHandle,
                filterIsFavorited: filterIsFavorited,
                filterTitle: filterTitle,
                filterTags: filterTags,
                sort: sort,
                pageNumber: pageNumber,
                pageSize: pageSize
            )
        )
    }

    public func update(data: Datadog.CreateOrUpdateWidgetRequestData) async throws(Datadog.Failure) -> Datadog.WidgetResponse {
        try await self.contract.v2.widgets.update(experienceType: self.experienceType, DatadogContracts21.V2.Widgets.Request.Update(data: data))
    }
}
