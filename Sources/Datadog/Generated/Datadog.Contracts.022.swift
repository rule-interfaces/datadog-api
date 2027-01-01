public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_1
public import Datadog_Types_16
public import Datadog_Types_9
public import IETF_RFC_9562

extension Datadog.Path.V2 {
    public struct AnnotationStep: Sendable {
        package let contract: DatadogContracts.API
        package let annotationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2 {
    public func annotation(_ annotationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.AnnotationStep { .init(contract: contract, annotationId: annotationId) }
}

extension Datadog.Path.V2.AnnotationStep {
    public func replace(data: Datadog.AnnotationRequestData) async throws(Datadog.Failure) -> Datadog.AnnotationResponse {
        try await self.contract.v2.annotation.replace(annotationId: self.annotationId, DatadogContracts1.V2.Annotation.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.annotation.delete(annotationId: self.annotationId) }
}
