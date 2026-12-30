public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Aws.Logs {
    public struct CheckAsync: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws.Logs {
    public var checkAsync: Datadog.Path.V1.Integration.Aws.Logs.CheckAsync { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.Logs.CheckAsync {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(accountId: String, lambdaArn: String) async throws(Datadog.Failure) -> Datadog.AWSLogsAsyncResponse {
        try await self.contract.v1.integration.aws.logs.checkAsync(DatadogContracts22.V1.Integration.Aws.Logs.CheckAsync.RequestValues.CallAsFunction(accountId: accountId, lambdaArn: lambdaArn))
    }
}
