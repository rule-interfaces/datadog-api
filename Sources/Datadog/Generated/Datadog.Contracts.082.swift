public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_4
public import Datadog_Types_22
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Form.Versions {
    public struct UpsertAndPublish: Sendable {
        package let contract: DatadogContracts.API
        package let formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Form.Versions {
    public var upsertAndPublish: Datadog.Path.V2.Form.Versions.UpsertAndPublish { .init(contract: contract, formId: formId) }
}

extension Datadog.Path.V2.Form.Versions.UpsertAndPublish {
    public func callAsFunction(data: Datadog.UpsertAndPublishFormVersionData) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.versions.upsertAndPublish(formId: self.formId, DatadogContracts4.V2.Forms.Versions.UpsertAndPublish.RequestValues.CallAsFunction(data: data))
    }
}
