public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Monitor {
    public struct Template: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Monitor {
    public var template: Datadog.Path.V2.Monitor.Template { .init(contract: contract) }
}

extension Datadog.Path.V2.Monitor.Template {
    public func list() async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateListResponse { try await self.contract.v2.monitor.template.list() }

    public func create(data: Datadog.MonitorUserTemplateCreateData) async throws(Datadog.Failure) -> Datadog.MonitorUserTemplateCreateResponse {
        try await self.contract.v2.monitor.template.create(DatadogContracts15.V2.Monitor.Template.Request.Create(data: data))
    }
}
