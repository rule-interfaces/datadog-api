public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct Forms: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var forms: Datadog.Path.V2.Forms { .init(contract: contract) }
}

extension Datadog.Path.V2.Forms {
    public func list() async throws(Datadog.Failure) -> Datadog.FormsResponse { try await self.contract.v2.forms.list() }

    public func create(data: Datadog.CreateFormData) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.create(DatadogContracts9.V2.Forms.Request.Create(data: data))
    }
}
