public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Degradations {
    public struct Backfill: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Degradations {
    public var backfill: Datadog.Path.V2.Page.Degradations.Backfill { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Page.Degradations.Backfill {
    public func callAsFunction(include: String? = nil, data: Datadog.CreateBackfilledDegradationRequestData? = nil) async throws(Datadog.Failure) -> Datadog.Degradation {
        try await self.contract.v2.statuspages.degradations.backfill(
            pageId: self.pageId,
            DatadogContracts12.V2.Statuspages.Degradations.Backfill.RequestValues.CallAsFunctionQuery(include: include),
            DatadogContracts12.V2.Statuspages.Degradations.Backfill.RequestValues.CallAsFunction(data: data)
        )
    }
}
