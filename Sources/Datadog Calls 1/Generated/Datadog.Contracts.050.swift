import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_21

extension Datadog.Path.V2.Annotation {
    public struct PageStep: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: String
    }
}

extension Datadog.Path.V2.Annotation {
    public func page(_ pageId: String) -> Datadog.Path.V2.Annotation.PageStep { .init(contract: contract, pageId: pageId) }
}

extension Datadog.Path.V2.Annotation.PageStep {
    public func get(startTime: Int64, endTime: Int64) async throws(Datadog.Failure) -> Datadog.PageAnnotationsResponse {
        try await self.contract.v2.annotation.page.get(pageId: self.pageId, DatadogContracts3.V2.Annotation.Page.Request.GetQuery(startTime: startTime, endTime: endTime))
    }
}
