public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15

extension Datadog.Path.V2.Integration.Aws {
    public struct IamPermissions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var iamPermissions: Datadog.Path.V2.Integration.Aws.IamPermissions { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.IamPermissions {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSIntegrationIamPermissionsResponse { try await self.contract.v2.integration.aws.iamPermissions.get() }
}
