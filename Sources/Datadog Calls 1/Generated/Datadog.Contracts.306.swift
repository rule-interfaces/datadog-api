import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Downtime: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var downtime: Datadog.Path.V2.Downtime { .init(contract: contract) }
}

extension Datadog.Path.V2.Downtime {
    public func list(currentOnly: Bool? = nil, include: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListDowntimesResponse {
        try await self.contract.v2.downtime.list(DatadogContracts7.V2.Downtime.Request.ListQuery(currentOnly: currentOnly, include: include, pageOffset: pageOffset, pageLimit: pageLimit))
    }

    public func create(data: Datadog.DowntimeCreateRequestData) async throws(Datadog.Failure) -> Datadog.DowntimeResponse {
        try await self.contract.v2.downtime.create(DatadogContracts7.V2.Downtime.Request.Create(data: data))
    }
}
