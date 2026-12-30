public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15

extension Datadog.Path.V2.Integration.Aws {
    public struct AvailableNamespaces: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var availableNamespaces: Datadog.Path.V2.Integration.Aws.AvailableNamespaces { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.AvailableNamespaces {
    public func list() async throws(Datadog.Failure) -> Datadog.AWSNamespacesResponse { try await self.contract.v2.integration.aws.availableNamespaces.list() }
}
