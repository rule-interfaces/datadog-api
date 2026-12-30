public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct UserDefinedFields: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public var userDefinedFields: Datadog.Path.V2.Incidents.Config.UserDefinedFields { .init(contract: contract) }
}

extension Datadog.Path.V2.Incidents.Config.UserDefinedFields {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        includeDeleted: Bool? = nil,
        filterIncidentType: String? = nil,
        include: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldListResponse {
        try await self.contract.v2.incidents.config.userDefinedFields.list(
            DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.ListQuery(
                pageSize: pageSize,
                pageNumber: pageNumber,
                includeDeleted: includeDeleted,
                filterIncidentType: filterIncidentType,
                include: include
            )
        )
    }

    public func create(data: Datadog.IncidentUserDefinedFieldCreateData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse {
        try await self.contract.v2.incidents.config.userDefinedFields.create(
            DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.CreateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Create(data: data)
        )
    }
}
