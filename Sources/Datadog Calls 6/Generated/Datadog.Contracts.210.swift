public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics {
    public struct Variable: Sendable {
        package let contract: DatadogContracts.API
        package let variableId: String
    }
}

extension Datadog.Path.V1.Synthetics {
    public func variable(_ variableId: String) -> Datadog.Path.V1.Synthetics.Variable { .init(contract: contract, variableId: variableId) }
}

extension Datadog.Path.V1.Synthetics.Variable {
    public func get() async throws(Datadog.Failure) -> Datadog.SyntheticsGlobalVariable { try await self.contract.v1.synthetics.variables.get(variableId: self.variableId) }

    public func update(
        description: String,
        name: String,
        tags: [String],
        attributes: Datadog.SyntheticsGlobalVariableAttributes? = nil,
        id: String? = nil,
        isFido: Bool? = nil,
        isTotp: Bool? = nil,
        parseTestOptions: Datadog.SyntheticsGlobalVariableParseTestOptions? = nil,
        parseTestPublicId: String? = nil,
        value: Datadog.SyntheticsGlobalVariableValue? = nil
    ) async throws(Datadog.Failure) -> Datadog.SyntheticsGlobalVariable {
        try await self.contract.v1.synthetics.variables.update(
            variableId: self.variableId,
            DatadogContracts23.V1.Synthetics.Variables.Request.Update(
                description: description,
                name: name,
                tags: tags,
                attributes: attributes,
                id: id,
                isFido: isFido,
                isTotp: isTotp,
                parseTestOptions: parseTestOptions,
                parseTestPublicId: parseTestPublicId,
                value: value
            )
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v1.synthetics.variables.delete(variableId: self.variableId) }
}
