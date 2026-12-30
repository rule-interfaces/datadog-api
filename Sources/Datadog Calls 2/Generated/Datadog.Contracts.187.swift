public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_9

extension Datadog.Path.V2.Integration.Aws {
    public struct ValidateCcmConfig: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var validateCcmConfig: Datadog.Path.V2.Integration.Aws.ValidateCcmConfig { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.ValidateCcmConfig {
    public func callAsFunction(data: Datadog.AWSCcmConfigValidationRequestData) async throws(Datadog.Failure) -> Datadog.AWSCcmConfigValidationResponse {
        try await self.contract.v2.integration.aws.validateCcmConfig(DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig.RequestValues.CallAsFunction(data: data))
    }
}
