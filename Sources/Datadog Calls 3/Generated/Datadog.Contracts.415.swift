public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_19

extension Datadog.Path.V2 {
    public struct Validate: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var validate: Datadog.Path.V2.Validate { .init(contract: contract) }
}

extension Datadog.Path.V2.Validate {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.ValidateV2Response { try await self.contract.v2.validate() }
}
