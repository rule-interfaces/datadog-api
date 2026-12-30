public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_13
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct Page: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func page(_ pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.StatusPage {
        try await self.contract.v2.statuspages.get(pageId: self.pageId, DatadogContracts20.V2.Statuspages.Request.GetQuery(include: include))
    }

    public func update(deleteSubscribers: Bool? = nil, include: String? = nil, data: Datadog.PatchStatusPageRequestData? = nil) async throws(Datadog.Failure) -> Datadog.StatusPage {
        try await self.contract.v2.statuspages.update(
            pageId: self.pageId,
            DatadogContracts20.V2.Statuspages.Request.UpdateQuery(deleteSubscribers: deleteSubscribers, include: include),
            DatadogContracts20.V2.Statuspages.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.delete(pageId: self.pageId) }

    public func publish() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.publish(pageId: self.pageId) }

    public func unpublish() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.unpublish(pageId: self.pageId) }
}
