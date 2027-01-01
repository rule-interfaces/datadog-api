public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_1

extension Datadog.Path.V1 {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var validate: Datadog.Path.V1.Validate { .init(contract: contract) }
}

extension Datadog.Path.V1.Validate {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.AuthenticationValidationResponse { try await self.contract.v1.validate() }
}
