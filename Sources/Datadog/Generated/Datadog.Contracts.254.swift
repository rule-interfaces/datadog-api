public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_6

extension Datadog.Path.V1.Integration.Pagerduty.Configuration {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Pagerduty.Configuration {
    public var services: Datadog.Path.V1.Integration.Pagerduty.Configuration.Services { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Pagerduty.Configuration.Services {
    public func create(serviceKey: String, serviceName: String) async throws(Datadog.Failure) -> Datadog.PagerDutyServiceName {
        try await self.contract.v1.integration.pagerduty.configuration.services.create(
            DatadogContracts14.V1.Integration.Pagerduty.Configuration.Services.Request.Create(serviceKey: serviceKey, serviceName: serviceName)
        )
    }
}
