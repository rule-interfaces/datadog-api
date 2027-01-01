public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_6

extension Datadog.Path.V1.Integration.Pagerduty.Configuration {
    public struct Service: Sendable {
        package let contract: DatadogContracts.API
        package let serviceName: String
    }
}

extension Datadog.Path.V1.Integration.Pagerduty.Configuration {
    public func service(_ serviceName: String) -> Datadog.Path.V1.Integration.Pagerduty.Configuration.Service { .init(contract: contract, serviceName: serviceName) }
}

extension Datadog.Path.V1.Integration.Pagerduty.Configuration.Service {
    public func get() async throws(Datadog.Failure) -> Datadog.PagerDutyServiceName { try await self.contract.v1.integration.pagerduty.configuration.services.get(serviceName: self.serviceName) }

    public func replace(serviceKey: String) async throws(Datadog.Failure) {
        try await self.contract.v1.integration.pagerduty.configuration.services.replace(
            serviceName: self.serviceName,
            DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Replace(serviceKey: serviceKey)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.integration.pagerduty.configuration.services.delete(serviceName: self.serviceName) }
}
