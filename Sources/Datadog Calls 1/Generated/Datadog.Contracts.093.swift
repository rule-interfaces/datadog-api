import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Cases {
    public struct Types: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Cases {
    public var types: Datadog.Path.V2.Cases.Types { .init(contract: contract) }
}

extension Datadog.Path.V2.Cases.Types {
    public func list() async throws(Datadog.Failure) -> Datadog.CaseTypesResponse { try await self.contract.v2.casesValue.types.list() }

    public func create(data: Datadog.CaseTypeCreate) async throws(Datadog.Failure) -> Datadog.CaseTypeResponse {
        try await self.contract.v2.casesValue.types.create(DatadogContracts1.V2.CasesValue.Types.Request.Create(data: data))
    }
}
