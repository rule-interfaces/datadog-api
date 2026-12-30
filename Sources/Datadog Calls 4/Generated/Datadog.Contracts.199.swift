public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19
public import IETF_RFC_3339

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration {
    public struct Subscriptions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration {
    public var subscriptions: Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions {
    public func list(
        status: DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery.Status? = nil,
        startTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionsResponse {
        try await self.contract.v2.securityMonitoring.sampleLogGeneration.subscriptions.list(
            DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.ListQuery(status: status, startTimestamp: startTimestamp, endTimestamp: endTimestamp)
        )
    }

    public func create(data: Datadog.SampleLogGenerationSubscriptionCreateData) async throws(Datadog.Failure) -> Datadog.SampleLogGenerationSubscriptionResponse {
        try await self.contract.v2.securityMonitoring.sampleLogGeneration.subscriptions.create(DatadogContracts2.V2.SecurityMonitoring.SampleLogGeneration.Subscriptions.Request.Create(data: data))
    }
}
