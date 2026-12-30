public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15

extension Datadog.Path.V2.Integration.Aws.Logs {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws.Logs {
    public var services: Datadog.Path.V2.Integration.Aws.Logs.Services { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.Logs.Services {
    public func list() async throws(Datadog.Failure) -> Datadog.AWSLogsServicesResponse { try await self.contract.v2.integration.aws.logs.services.list() }
}
