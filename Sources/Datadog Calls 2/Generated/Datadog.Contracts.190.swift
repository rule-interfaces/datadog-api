public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig {
    public struct CcmConfig: Sendable {
        package let contract: DatadogContracts.API
        package let awsAccountConfigId: String
    }
}

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig {
    public var ccmConfig: Datadog.Path.V2.Integration.Aws.AwsAccountConfig.CcmConfig { .init(contract: contract, awsAccountConfigId: awsAccountConfigId) }
}

extension Datadog.Path.V2.Integration.Aws.AwsAccountConfig.CcmConfig {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse { try await self.contract.v2.integration.aws.accounts.ccmConfig.get(awsAccountConfigId: self.awsAccountConfigId) }

    public func create(data: Datadog.AWSCcmConfigRequestData) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse {
        try await self.contract.v2.integration.aws.accounts.ccmConfig.create(
            awsAccountConfigId: self.awsAccountConfigId,
            DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Create(data: data)
        )
    }

    public func update(data: Datadog.AWSCcmConfigRequestData) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigResponse {
        try await self.contract.v2.integration.aws.accounts.ccmConfig.update(
            awsAccountConfigId: self.awsAccountConfigId,
            DatadogContracts12.V2.Integration.Aws.Accounts.CcmConfig.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.aws.accounts.ccmConfig.delete(awsAccountConfigId: self.awsAccountConfigId) }
}
