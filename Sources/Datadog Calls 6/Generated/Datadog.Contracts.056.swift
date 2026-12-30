public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_20
public import Datadog_Types_13
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Degradation {
    public struct Update: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let degradationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Degradation {
    public func update(_ updateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Page.Degradation.Update {
        .init(contract: contract, pageId: pageId, degradationId: degradationId, updateId: updateId)
    }
}

extension Datadog.Path.V2.Page.Degradation.Update {
    public func update(include: String? = nil, data: Datadog.PatchDegradationUpdateRequestData? = nil) async throws(Datadog.Failure) -> Datadog.DegradationUpdate {
        try await self.contract.v2.statuspages.degradations.updates.update(
            pageId: self.pageId,
            degradationId: self.degradationId,
            updateId: self.updateId,
            DatadogContracts20.V2.Statuspages.Degradations.Updates.Request.UpdateQuery(include: include),
            DatadogContracts20.V2.Statuspages.Degradations.Updates.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) {
        try await self.contract.v2.statuspages.degradations.updates.delete(pageId: self.pageId, degradationId: self.degradationId, updateId: self.updateId)
    }
}
