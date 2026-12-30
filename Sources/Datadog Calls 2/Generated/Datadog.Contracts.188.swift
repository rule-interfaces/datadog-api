public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V2.Integration.Aws {
    public struct ValidateManagedPolicy: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var validateManagedPolicy: Datadog.Path.V2.Integration.Aws.ValidateManagedPolicy { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.ValidateManagedPolicy {
    public func callAsFunction(data: Datadog.AWSManagedPolicyValidationRequestData) async throws(Datadog.Failure) -> Datadog.AWSManagedPolicyValidationResponse {
        try await self.contract.v2.integration.aws.validateManagedPolicy(DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy.RequestValues.CallAsFunction(data: data))
    }
}
