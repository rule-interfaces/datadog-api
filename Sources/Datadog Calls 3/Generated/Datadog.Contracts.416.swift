public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct ValidateKeys: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var validateKeys: Datadog.Path.V2.ValidateKeys { .init(contract: contract) }
}

extension Datadog.Path.V2.ValidateKeys {
    public func get() async throws(Datadog.Failure) -> Datadog.ValidateAPIKeyResponse { try await self.contract.v2.validateKeys.get() }
}
