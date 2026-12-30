public import Datadog_Calls_1
public import Datadog_Contracts_14
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Metrics {
    public struct DerivedMetrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Metrics {
    public var derivedMetrics: Datadog.Path.V2.Metrics.DerivedMetrics { .init(contract: contract) }
}

extension Datadog.Path.V2.Metrics.DerivedMetrics {
    public func create(data: Datadog.DerivedMetricCreateData) async throws(Datadog.Failure) -> Datadog.DerivedMetricResponse {
        try await self.contract.v2.metrics.derivedMetrics.create(DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Create(data: data)).body
    }

    public func createReply(
        data: Datadog.DerivedMetricCreateData
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts14.V2.Metrics.DerivedMetrics.Reply.CreateHeaders, Datadog.DerivedMetricResponse> {
        try await self.contract.v2.metrics.derivedMetrics.create(DatadogContracts14.V2.Metrics.DerivedMetrics.Request.Create(data: data))
    }
}
