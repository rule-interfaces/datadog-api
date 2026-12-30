public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Integration.Servicenow {
    public struct Handles: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Servicenow {
    public var handles: Datadog.Path.V2.Integration.Servicenow.Handles { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Servicenow.Handles {
    public func list() async throws(Datadog.Failure) -> Datadog.ServiceNowTemplatesResponse { try await self.contract.v2.integration.servicenow.handles.list() }

    public func create(data: Datadog.ServiceNowTemplateCreateRequestData) async throws(Datadog.Failure) -> Datadog.ServiceNowTemplateResponse {
        try await self.contract.v2.integration.servicenow.handles.create(DatadogContracts12.V2.Integration.Servicenow.Handles.Request.Create(data: data))
    }
}
