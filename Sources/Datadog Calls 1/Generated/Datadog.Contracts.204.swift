public import Datadog_Contracts_6
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Cost {
    public struct UnitCosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cost {
    public var unitCosts: Datadog.Path.V2.Cost.UnitCosts { .init(contract: contract) }
}

extension Datadog.Path.V2.Cost.UnitCosts {
    public func list() async throws(Datadog.Failure) -> Datadog.UnitCostsResponse { try await self.contract.v2.cost.unitCosts.list() }

    public func create(data: Datadog.UnitCostCreateRequestData) async throws(Datadog.Failure) -> Datadog.UnitCostResponse {
        try await self.contract.v2.cost.unitCosts.create(DatadogContracts6.V2.Cost.UnitCosts.Request.Create(data: data)).body
    }

    public func createReply(
        data: Datadog.UnitCostCreateRequestData
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<DatadogContracts6.V2.Cost.UnitCosts.Reply.CreateHeaders, Datadog.UnitCostResponse> {
        try await self.contract.v2.cost.unitCosts.create(DatadogContracts6.V2.Cost.UnitCosts.Request.Create(data: data))
    }
}
