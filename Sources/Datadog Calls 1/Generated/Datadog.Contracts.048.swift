import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct Annotation: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var annotation: Datadog.Path.V2.Annotation { .init(contract: contract) }
}

extension Datadog.Path.V2.Annotation {
    public func list(pageId: String, startTime: Int64, endTime: Int64, widgetId: String? = nil) async throws(Datadog.Failure) -> Datadog.AnnotationsResponse {
        try await self.contract.v2.annotation.list(DatadogContracts3.V2.Annotation.Request.ListQuery(pageId: pageId, startTime: startTime, endTime: endTime, widgetId: widgetId))
    }

    public func create(data: Datadog.AnnotationRequestData) async throws(Datadog.Failure) -> Datadog.AnnotationResponse {
        try await self.contract.v2.annotation.create(DatadogContracts3.V2.Annotation.Request.Create(data: data))
    }
}
