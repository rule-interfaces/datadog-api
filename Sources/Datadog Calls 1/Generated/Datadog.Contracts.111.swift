import Datadog_Contracts_5
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20

extension Datadog.Path.V2.Cases.CaseType {
    public struct CustomAttribute: Sendable {
        package let contract: DatadogContracts.API
        package let caseTypeId: String
        package let customAttributeId: String
    }
}

extension Datadog.Path.V2.Cases.CaseType {
    public func customAttribute(_ customAttributeId: String) -> Datadog.Path.V2.Cases.CaseType.CustomAttribute {
        .init(contract: contract, caseTypeId: caseTypeId, customAttributeId: customAttributeId)
    }
}

extension Datadog.Path.V2.Cases.CaseType.CustomAttribute {
    public func update(data: Datadog.CustomAttributeConfigUpdate) async throws(Datadog.Failure) -> Datadog.CustomAttributeConfigResponse {
        try await self.contract.v2.casesValue.types.customAttributes.update(
            caseTypeId: self.caseTypeId,
            customAttributeId: self.customAttributeId,
            DatadogContracts5.V2.CasesValue.Types.CustomAttributes.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.casesValue.types.customAttributes.delete(caseTypeId: self.caseTypeId, customAttributeId: self.customAttributeId) }
}
