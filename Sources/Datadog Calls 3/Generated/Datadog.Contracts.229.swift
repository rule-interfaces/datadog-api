public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public struct Scalar: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics {
    public var scalar: Datadog.Path.V2.ProductAnalytics.Analytics.Scalar { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Analytics.Scalar {
    public func callAsFunction(data: Datadog.ProductAnalyticsAnalyticsRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsScalarResponse {
        try await self.contract.v2.productAnalytics.analytics.scalar(DatadogContracts16.V2.ProductAnalytics.Analytics.Scalar.RequestValues.CallAsFunction(data: data))
    }
}
