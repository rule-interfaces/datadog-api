public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17
public import Datadog_Types_23

extension Datadog.Path.V2.Incidents.Config {
    public struct UserDefinedField: Sendable {
        package let contract: DatadogContracts.API
        package let fieldId: String
    }
}

extension Datadog.Path.V2.Incidents.Config {
    public func userDefinedField(_ fieldId: String) -> Datadog.Path.V2.Incidents.Config.UserDefinedField { .init(contract: contract, fieldId: fieldId) }
}

extension Datadog.Path.V2.Incidents.Config.UserDefinedField {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse {
        try await self.contract.v2.incidents.config.userDefinedFields.get(fieldId: self.fieldId, DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.IncidentUserDefinedFieldUpdateData, include: String? = nil) async throws(Datadog.Failure) -> Datadog.IncidentUserDefinedFieldResponse {
        try await self.contract.v2.incidents.config.userDefinedFields.update(
            fieldId: self.fieldId,
            DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.UpdateQuery(include: include),
            DatadogContracts10.V2.Incidents.Config.UserDefinedFields.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.incidents.config.userDefinedFields.delete(fieldId: self.fieldId) }
}
