public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public struct Scalar: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.ProductAnalytics.Journey {
    public var scalar: Datadog.Path.V2.ProductAnalytics.Journey.Scalar { .init(contract: contract) }
}

extension Datadog.Path.V2.ProductAnalytics.Journey.Scalar {
    public func callAsFunction(data: Datadog.ProductAnalyticsJourneyScalarRequestData) async throws(Datadog.Failure) -> Datadog.ProductAnalyticsJourneyScalarResponse {
        try await self.contract.v2.productAnalytics.journey.scalar(DatadogContracts16.V2.ProductAnalytics.Journey.Scalar.RequestValues.CallAsFunction(data: data))
    }
}
