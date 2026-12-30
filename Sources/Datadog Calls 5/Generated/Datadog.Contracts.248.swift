public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_22
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Form {
    public struct Versions: Sendable {
        package let contract: DatadogContracts.API
        package let formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Form {
    public var versions: Datadog.Path.V2.Form.Versions { .init(contract: contract, formId: formId) }
}

extension Datadog.Path.V2.Form.Versions {
    public func callAsFunction(data: Datadog.UpsertFormVersionData) async throws(Datadog.Failure) -> Datadog.FormVersionResponse {
        try await self.contract.v2.forms.versions(formId: self.formId, DatadogContracts9.V2.Forms.Versions.RequestValues.CallAsFunction(data: data))
    }
}
