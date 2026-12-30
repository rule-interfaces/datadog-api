public import Datadog_Calls_1
import Datadog_Contracts_22

extension Datadog.Path.V1.Integration.Aws {
    public struct AvailableNamespaceRules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws {
    public var availableNamespaceRules: Datadog.Path.V1.Integration.Aws.AvailableNamespaceRules { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.AvailableNamespaceRules {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> [String] { try await self.contract.v1.integration.aws.availableNamespaceRules.list() }
}
