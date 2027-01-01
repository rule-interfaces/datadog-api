public import Coder
import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_17
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder {
    public struct BlueprintStep: Sendable {
        package let contract: DatadogContracts.API
        package let blueprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.AppBuilder {
    public func blueprint(_ blueprintId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.AppBuilder.BlueprintStep { .init(contract: contract, blueprintId: blueprintId) }
}

extension Datadog.Path.V2.AppBuilder.BlueprintStep {
    public func get() async throws(Datadog.Failure) -> Datadog.GetBlueprintResponse { try await self.contract.v2.appBuilder.blueprint.get(blueprintId: self.blueprintId) }
}
