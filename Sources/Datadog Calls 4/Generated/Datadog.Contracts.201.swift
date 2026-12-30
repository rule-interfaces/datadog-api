public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration {
    public struct ContentPack: Sendable {
        package let contract: DatadogContracts.API
        package let contentPackId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration {
    public func contentPack(_ contentPackId: String) -> Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.ContentPack { .init(contract: contract, contentPackId: contentPackId) }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.ContentPack {
    public func delete() async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionResponse {
        try await self.contract.v2.securityMonitoring.sampleLogGeneration.subscriptions.delete(contentPackId: self.contentPackId)
    }
}
