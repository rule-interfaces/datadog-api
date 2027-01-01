public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.Sourcemaps {
    public struct ServiceRepositoryInfo: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Sourcemaps {
    public var serviceRepositoryInfo: Datadog.Path.V2.Sourcemaps.ServiceRepositoryInfo { .init(contract: contract) }
}

extension Datadog.Path.V2.Sourcemaps.ServiceRepositoryInfo {
    public func create(data: Datadog.ServiceRepositoryInfoRequestData) async throws(Datadog.Failure) -> Datadog.ServiceRepositoryInfoResponse {
        try await self.contract.v2.sourcemaps.serviceRepositoryInfo.create(DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Request.Create(data: data))
    }
}
