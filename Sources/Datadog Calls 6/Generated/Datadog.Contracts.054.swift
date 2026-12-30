public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_2
public import Datadog_Types_21
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Degradation: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public func degradation(_ degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.Degradation { .init(contract: contract, pageId: pageId, degradationId: degradationId) }
}

extension Datadog.Path.V2.Page.Degradation {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.Degradation {
        try await self.contract.v2.statuspages.degradations.get(
            pageId: self.pageId,
            degradationId: self.degradationId,
            DatadogContracts20.V2.Statuspages.Degradations.Request.GetQuery(include: include)
        )
    }

    public func update(
        notifySubscribers: Bool? = nil,
        include: String? = nil,
        data: Datadog.PatchDegradationRequestData? = nil,
        meta: Datadog.DegradationRequestMeta? = nil
    ) async throws(Datadog.Failure) -> Datadog.Degradation {
        try await self.contract.v2.statuspages.degradations.update(
            pageId: self.pageId,
            degradationId: self.degradationId,
            DatadogContracts20.V2.Statuspages.Degradations.Request.UpdateQuery(notifySubscribers: notifySubscribers, include: include),
            DatadogContracts20.V2.Statuspages.Degradations.Request.Update(data: data, meta: meta)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.statuspages.degradations.delete(pageId: self.pageId, degradationId: self.degradationId) }
}
