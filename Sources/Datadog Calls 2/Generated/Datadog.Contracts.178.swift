public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Integration.Aws {
    public struct Accounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var accounts: Datadog.Path.V2.Integration.Aws.Accounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.Accounts {
    public func list(awsAccountId: String? = nil) async throws(Datadog.Failure) -> Datadog.AWSAccountsResponse {
        try await self.contract.v2.integration.aws.accounts.list(DatadogContracts12.V2.Integration.Aws.Accounts.Request.ListQuery(awsAccountId: awsAccountId))
    }

    public func create(data: Datadog.AWSAccountCreateRequestData) async throws(Datadog.Failure) -> Datadog.AWSAccountResponse {
        try await self.contract.v2.integration.aws.accounts.create(DatadogContracts12.V2.Integration.Aws.Accounts.Request.Create(data: data))
    }
}
