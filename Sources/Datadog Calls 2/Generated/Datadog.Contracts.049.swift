public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_20
public import Datadog_Types_24

extension Datadog.Path.V2.Forms {
    public struct CreateAndPublish: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Forms {
    public var createAndPublish: Datadog.Path.V2.Forms.CreateAndPublish { .init(contract: contract) }
}

extension Datadog.Path.V2.Forms.CreateAndPublish {
    public func callAsFunction(data: Datadog.CreateFormData) async throws(Datadog.Failure) -> Datadog.FormResponse {
        try await self.contract.v2.forms.createAndPublish(DatadogContracts9.V2.Forms.CreateAndPublish.RequestValues.CallAsFunction(data: data))
    }
}
