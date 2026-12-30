public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Aws.Logs {
    public struct ServicesAsync: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws.Logs {
    public var servicesAsync: Datadog.Path.V1.Integration.Aws.Logs.ServicesAsync { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.Logs.ServicesAsync {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(accountId: String, services: [String]) async throws(Datadog.Failure) -> Datadog.AWSLogsAsyncResponse {
        try await self.contract.v1.integration.aws.logs.servicesAsync.create(DatadogContracts22.V1.Integration.Aws.Logs.ServicesAsync.Request.Create(accountId: accountId, services: services))
    }
}
