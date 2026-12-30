public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_10
public import Datadog_Types_13
public import Datadog_Types_17
public import Datadog_Types_22
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Form: Sendable {
        package let contract: DatadogContracts.API
        package let formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func form(_ formId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Form { .init(contract: contract, formId: formId) }
}

extension Datadog.Path.V2.Form {
    public func get(version: String? = nil) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.get(formId: self.formId, DatadogContracts9.V2.Forms.Request.GetQuery(version: version))
    }

    public func update(data: Datadog.UpdateFormData) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.update(formId: self.formId, DatadogContracts9.V2.Forms.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) -> Datadog.DeleteFormResponse { try await self.contract.v2.forms.delete(formId: self.formId) }

    public func clone(data: Datadog.CloneFormData) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.clone(formId: self.formId, DatadogContracts9.V2.Forms.Request.Clone(data: data))
    }

    public func publish(data: Datadog.PublishFormData) async throws(Datadog.Failure) -> Datadog.FormPublicationResponse {
        try await self.contract.v2.forms.publish(formId: self.formId, DatadogContracts9.V2.Forms.Request.Publish(data: data))
    }
}
