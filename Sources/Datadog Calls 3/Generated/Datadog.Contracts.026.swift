public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Recover {
    public struct Requests: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Recover {
    public var requests: Datadog.Path.V2.Rum.Recover.Requests { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Recover.Requests {
    public func list(limit: Int32? = nil, cursor: String? = nil, from: Int64? = nil, to: Int64? = nil, query: String? = nil) async throws(Datadog.Failure) -> Datadog.RUMRecoveryBatchListResponse {
        try await self.contract.v2.rum.recover.requests.list(DatadogContracts10.V2.Rum.Recover.Requests.Request.ListQuery(limit: limit, cursor: cursor, from: from, to: to, query: query))
    }

    public func create(data: Datadog.RUMRecoveryCreateData) async throws(Datadog.Failure) -> Datadog.RUMRecoveryCreateResponse {
        try await self.contract.v2.rum.recover.requests.create(DatadogContracts10.V2.Rum.Recover.Requests.Request.Create(data: data))
    }
}
