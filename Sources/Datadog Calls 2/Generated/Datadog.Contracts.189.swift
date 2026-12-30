public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_24

extension Datadog.Path.V2.Integration.Aws {
    public struct AwsAccountConfig: Sendable {
        package let contract: DatadogContracts.API
        package let awsAccountConfigId: String
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public func awsAccountConfig(_ awsAccountConfigId: String) -> Datadog.Path.V2.Integration.Aws.AwsAccountConfig { .init(contract: contract, awsAccountConfigId: awsAccountConfigId) }
}

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSAccountResponse { try await self.contract.v2.integration.aws.accounts.get(awsAccountConfigId: self.awsAccountConfigId) }

    public func update(data: Datadog.AWSAccountUpdateRequestData) async throws(Datadog.Failure) -> Datadog.AWSAccountResponse {
        try await self.contract.v2.integration.aws.accounts.update(awsAccountConfigId: self.awsAccountConfigId, DatadogContracts12.V2.Integration.Aws.Accounts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.aws.accounts.delete(awsAccountConfigId: self.awsAccountConfigId) }
}
