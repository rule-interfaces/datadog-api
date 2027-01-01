public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_16
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Widget: Sendable {
        package let contract: DatadogContracts.API
        package let experienceType: String
        package let uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func widget(_ experienceType: String, _ uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Widget { .init(contract: contract, experienceType: experienceType, uuid: uuid) }
}

extension Datadog.Path.V2.Widget {
    public func get() async throws(Datadog.Failure) -> Datadog.WidgetResponse { try await self.contract.v2.widgets.get(experienceType: self.experienceType, uuid: self.uuid) }

    public func replace(data: Datadog.CreateOrUpdateWidgetRequestData) async throws(Datadog.Failure) -> Datadog.WidgetResponse {
        try await self.contract.v2.widgets.replace(experienceType: self.experienceType, uuid: self.uuid, DatadogContracts13.V2.Widgets.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.widgets.delete(experienceType: self.experienceType, uuid: self.uuid) }
}
