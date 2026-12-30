public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions {
    public struct Bulk: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions {
    public var bulk: Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk {
    public func create(data: Datadog.SampleLogGenerationBulkSubscriptionData) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationBulkSubscriptionResponse {
        try await self.contract.v2.securityMonitoring.sampleLogGeneration.subscriptions.bulk.create(
            DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Bulk.Request.Create(data: data)
        )
    }
}
