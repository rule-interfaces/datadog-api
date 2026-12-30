public import Datadog_Calls_1
import Datadog_Contracts_5
public import Datadog_Types_16
public import Datadog_Types_22

extension Datadog.Path.V2.Case {
    public struct CustomAttribute: Sendable {
        package let contract: DatadogContracts.API
        package let caseId: String
        package let customAttributeKey: String
    }
}

extension Datadog.Path.V2.Case {
    public func customAttribute(_ customAttributeKey: String) -> Datadog.Path.V2.Case.CustomAttribute { .init(contract: contract, caseId: caseId, customAttributeKey: customAttributeKey) }
}

extension Datadog.Path.V2.Case.CustomAttribute {
    public func update(data: Datadog.CaseUpdateCustomAttribute) async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.customAttributes.update(
            caseId: self.caseId,
            customAttributeKey: self.customAttributeKey,
            DatadogContracts5.V2.CasesValue.CustomAttributes.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.CaseResponse {
        try await self.contract.v2.casesValue.customAttributes.delete(caseId: self.caseId, customAttributeKey: self.customAttributeKey)
    }
}
