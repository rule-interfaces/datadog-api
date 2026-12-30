public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_17
public import Datadog_Types_24

extension Datadog.Path.V2.Synthetics.Variable {
    public struct Jsonpatch: Sendable {
        package let contract: DatadogContracts.API
        package let variableId: String
    }
}

extension Datadog.Path.V2.Synthetics.Variable {
    public var jsonpatch: Datadog.Path.V2.Synthetics.Variable.Jsonpatch { .init(contract: contract, variableId: variableId) }
}

extension Datadog.Path.V2.Synthetics.Variable.Jsonpatch {
    public func update(data: Datadog.GlobalVariableJsonPatchRequestData) async throws(Datadog.Failure) -> Datadog.GlobalVariableResponse {
        try await self.contract.v2.synthetics.variables.jsonpatch.update(variableId: self.variableId, DatadogContracts20.V2.Synthetics.Variables.Jsonpatch.Request.Update(data: data))
    }
}
