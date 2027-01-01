public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_2
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page {
    public struct Degradations: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page {
    public var degradations: Datadog.Path.V2.Page.Degradations { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.Degradations {
    public func create(
        notifySubscribers: Bool? = nil,
        include: String? = nil,
        data: Datadog.CreateDegradationRequestData? = nil,
        meta: Datadog.DegradationRequestMeta? = nil
    ) async throws(Datadog.Failure) -> Datadog.Degradation {
        try await self.contract.v2.statuspages.degradations.create(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.Degradations.Request.CreateQuery(notifySubscribers: notifySubscribers, include: include),
            DatadogContracts12.V2.Statuspages.Degradations.Request.Create(data: data, meta: meta)
        )
    }
}
