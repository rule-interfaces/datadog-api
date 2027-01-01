public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Components: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var components: Datadog.Path.V2.Page.Components { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.Components {
    public func list(include: String? = nil) async throws(Datadog.Failure) -> Datadog.StatusPagesComponentArray {
        try await self.contract.v2.statuspages.components.list(pageId: self.pageId, DatadogContracts12.V2.Statuspages.Components.Request.ListQuery(include: include))
    }

    public func create(include: String? = nil, data: Datadog.CreateComponentRequestData? = nil) async throws(Datadog.Failure) -> Datadog.StatusPagesComponent {
        try await self.contract.v2.statuspages.components.create(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.Components.Request.CreateQuery(include: include),
            DatadogContracts12.V2.Statuspages.Components.Request.Create(data: data)
        )
    }
}
