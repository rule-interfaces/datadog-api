public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.Monitor.Template {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Monitor.Template {
    public var validate: Datadog.Path.V2.Monitor.Template.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.Monitor.Template.Validate {
    public func callAsFunction(data: Datadog.MonitorUserTemplateCreateData) async throws(Datadog.Failure) {
        try await self.contract.v2.monitor.template.validate(DatadogContracts15.V2.Monitor.Template.Validate.RequestValues.CallAsFunction(data: data))
    }
}
