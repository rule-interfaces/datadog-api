public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_2
public import Datadog_Types_9

extension Datadog.Path.V1 {
    public struct DistributionPoints: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1 {
    public var distributionPoints: Datadog.Path.V1.DistributionPoints { .init(contract: contract) }
}

extension Datadog.Path.V1.DistributionPoints {
    public func create(series: [Datadog.DistributionPointsSeries], contentEncoding: String? = nil) async throws(Datadog.Failure) -> Datadog.V1IntakePayloadAccepted {
        try await self.contract.v1.distributionPoints.create(
            DatadogContracts22.V1.DistributionPoints.Request.CreateHeaders(contentEncoding: contentEncoding),
            DatadogContracts22.V1.DistributionPoints.Request.Create(series: series)
        )
    }
}
