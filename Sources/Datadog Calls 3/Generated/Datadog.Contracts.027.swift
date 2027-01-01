public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_21

extension Datadog.Path.V2.Rum.Recover {
    public struct Sessions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum.Recover {
    public var sessions: Datadog.Path.V2.Rum.Recover.Sessions { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Recover.Sessions {
    public func create(data: Datadog.RUMArchiveSessionsSearchData) async throws(Datadog.Failure) -> Datadog.RUMArchiveSessionsResponse {
        try await self.contract.v2.rum.recover.sessions.create(DatadogContracts10.V2.Rum.Recover.Sessions.Request.Create(data: data))
    }
}
