public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_10
public import Datadog_Types_19
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct Page: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: String
    }
}

extension Datadog.Path.V2.OnCall {
    public func page(_ pageId: String) -> Datadog.Path.V2.OnCall.Page { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.OnCall.Page {
    public func get() async throws(Datadog.Failure) -> Datadog.OnCallPageResponse { try await self.contract.v2.onCall.pages.get(pageId: self.pageId) }

    public func acknowledge() async throws(Datadog.Failure) { try await self.contract.v2.onCall.pages.acknowledge(pageId: self.pageId) }

    public func comments(data: Datadog.CreateOnCallPageCommentRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.onCall.pages.comments(pageId: self.pageId, DatadogContracts15.V2.OnCall.Pages.Request.Comments(data: data))
    }

    public func escalate() async throws(Datadog.Failure) { try await self.contract.v2.onCall.pages.escalate(pageId: self.pageId) }

    public func reroute(data: Datadog.RerouteOnCallPageRequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.onCall.pages.reroute(pageId: self.pageId, DatadogContracts15.V2.OnCall.Pages.Request.Reroute(data: data))
    }

    public func resolve() async throws(Datadog.Failure) { try await self.contract.v2.onCall.pages.resolve(pageId: self.pageId) }
}
