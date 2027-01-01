public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V1.Integration.Aws {
    public struct Logs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws {
    public var logs: Datadog.Path.V1.Integration.Aws.Logs { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.Logs {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> [Datadog.AWSLogsListResponse] { try await self.contract.v1.integration.aws.logs.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(accountId: String, lambdaArn: String) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.logs.create(DatadogContracts14.V1.Integration.Aws.Logs.Request.Create(accountId: accountId, lambdaArn: lambdaArn))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(accountId: String, lambdaArn: String) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v1.integration.aws.logs.delete(DatadogContracts14.V1.Integration.Aws.Logs.Request.Delete(accountId: accountId, lambdaArn: lambdaArn))
    }
}
