import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_20

extension Datadog.Path.V2.Dora {
    public struct Failures: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dora {
    public var failures: Datadog.Path.V2.Dora.Failures { .init(contract: contract) }
}

extension Datadog.Path.V2.Dora.Failures {
    public func create(data: Datadog.DORAListFailuresRequestData) async throws(Datadog.Failure) -> Datadog.DORAFailuresListResponse {
        try await self.contract.v2.dora.failures.create(DatadogContracts7.V2.Dora.Failures.Request.Create(data: data))
    }
}
