public import Datadog_Calls_1
import Datadog_Contracts_16
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Powerpacks: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var powerpacks: Datadog.Path.V2.Powerpacks { .init(contract: contract) }
}

extension Datadog.Path.V2.Powerpacks {
    public func list(pageLimit: Int64? = nil, pageOffset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListPowerpacksResponse {
        try await self.contract.v2.powerpacks.list(DatadogContracts16.V2.Powerpacks.Request.ListQuery(pageLimit: pageLimit, pageOffset: pageOffset))
    }

    public func create(data: Datadog.PowerpackData? = nil) async throws(Datadog.Failure) -> Datadog.PowerpackResponse {
        try await self.contract.v2.powerpacks.create(DatadogContracts16.V2.Powerpacks.Request.Create(data: data))
    }
}
