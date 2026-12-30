public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_1
public import JSON

extension Datadog.Path.V1.Integration.Aws.Logs {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws.Logs {
    public var services: Datadog.Path.V1.Integration.Aws.Logs.Services { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.Logs.Services {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> [Datadog.AWSLogsListServicesResponse] { try await self.contract.v1.integration.aws.logs.services.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(accountId: String, services: [String]) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.logs.services.create(DatadogContracts22.V1.Integration.Aws.Logs.Services.Request.Create(accountId: accountId, services: services))
    }
}
