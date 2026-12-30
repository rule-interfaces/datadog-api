public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15

extension Datadog.Path.V2.Integration.Aws {
    public struct GenerateNewExternalId: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var generateNewExternalId: Datadog.Path.V2.Integration.Aws.GenerateNewExternalId { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.GenerateNewExternalId {
    public func callAsFunction() async throws(Datadog.Failure) -> Datadog.AWSNewExternalIDResponse { try await self.contract.v2.integration.aws.generateNewExternalId() }
}
