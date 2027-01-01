public import Coder
import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import IETF_RFC_9562

extension Datadog.Path.V2.Cost {
    public struct UnitCost: Sendable {
        package let contract: DatadogContracts.API
        package let unitCostId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Cost {
    public func unitCost(_ unitCostId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Cost.UnitCost { .init(contract: contract, unitCostId: unitCostId) }
}

extension Datadog.Path.V2.Cost.UnitCost {
    public func get() async throws(Datadog.Failure) -> Datadog.UnitCostResponse { try await self.contract.v2.cost.unitCosts.get(unitCostId: self.unitCostId) }

    public func replace(data: Datadog.UnitCostUpdateRequestData) async throws(Datadog.Failure) -> Datadog.UnitCostResponse {
        try await self.contract.v2.cost.unitCosts.replace(unitCostId: self.unitCostId, DatadogContracts2.V2.Cost.UnitCosts.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.cost.unitCosts.delete(unitCostId: self.unitCostId) }
}
