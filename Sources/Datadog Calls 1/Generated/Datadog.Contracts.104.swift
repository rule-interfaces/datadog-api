import Datadog_Contracts_1
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Cases.CaseType {
    public struct CustomAttributes: Sendable {
        package let contract: DatadogContracts.API
        package let caseTypeId: String
    }
}

extension Datadog.Path.V2.Cases.CaseType {
    public var customAttributes: Datadog.Path.V2.Cases.CaseType.CustomAttributes { .init(contract: contract, caseTypeId: caseTypeId) }
}

extension Datadog.Path.V2.Cases.CaseType.CustomAttributes {
    public func list() async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigsResponse { try await self.contract.v2.casesValue.types.customAttributes.list(caseTypeId: self.caseTypeId) }

    public func create(data: Datadog.CustomAttributeConfigCreate) async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigResponse {
        try await self.contract.v2.casesValue.types.customAttributes.create(caseTypeId: self.caseTypeId, DatadogContracts1.V2.CasesValue.Types.CustomAttributes.Request.Create(data: data))
    }
}
