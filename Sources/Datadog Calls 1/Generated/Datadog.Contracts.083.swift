import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_19
public import Datadog_Types_24

extension Datadog.Path.V2.BitsAi {
    public struct Investigations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.BitsAi {
    public var investigations: Datadog.Path.V2.BitsAi.Investigations { .init(contract: contract) }
}

extension Datadog.Path.V2.BitsAi.Investigations {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil, filterMonitorId: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListInvestigationsResponse {
        try await self.contract.v2.bitsAi.investigations.list(
            DatadogContracts1.V2.BitsAi.Investigations.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit, filterMonitorId: filterMonitorId)
        )
    }

    public func create(data: Datadog.TriggerInvestigationRequestData) async throws(Datadog.Failure) -> Datadog.TriggerInvestigationResponse {
        try await self.contract.v2.bitsAi.investigations.create(DatadogContracts1.V2.BitsAi.Investigations.Request.Create(data: data))
    }
}
