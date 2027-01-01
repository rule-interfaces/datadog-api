public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_8

extension Datadog.Path.V1.Synthetics {
    public struct Variables: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Synthetics {
    public var variables: Datadog.Path.V1.Synthetics.Variables { .init(contract: contract) }
}

extension Datadog.Path.V1.Synthetics.Variables {
    public func list() async throws(Datadog.Failure) -> Datadog.SyntheticsListGlobalVariablesResponse { try await self.contract.v1.synthetics.variables.list() }

    public func create(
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
        try await self.contract.v1.synthetics.variables.create(
            DatadogContracts14.V1.Synthetics.Variables.Request.Create(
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
}
