public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Component: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let componentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public func component(_ componentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.Component { .init(contract: contract, pageId: pageId, componentId: componentId) }
}

extension Datadog.Path.V2.Page.Component {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent {
        try await self.contract.v2.statuspages.components.get(pageId: self.pageId, componentId: self.componentId, DatadogContracts12.V2.Statuspages.Components.Request.GetQuery(include: include))
    }

    public func update(include: String? = nil, data: Datadog.PatchComponentRequestData? = nil) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent {
        try await self.contract.v2.statuspages.components.update(
            pageId: self.pageId,
            componentId: self.componentId,
            DatadogContracts12.V2.Statuspages.Components.Request.UpdateQuery(include: include),
            DatadogContracts12.V2.Statuspages.Components.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.components.delete(pageId: self.pageId, componentId: self.componentId) }
}
