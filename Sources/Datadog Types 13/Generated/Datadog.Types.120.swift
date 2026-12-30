public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageAnnotationsAttributes: Hashable, Sendable, JSON.Coded {
        public var annotations: [String: Datadog.AnnotationInPage]
        public var globalAnnotations: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var widgetMapping: [String: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]]

        public init(annotations: [String: Datadog.AnnotationInPage], globalAnnotations: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], widgetMapping: [String: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]]) {
            self.annotations = annotations
            self.globalAnnotations = globalAnnotations
            self.widgetMapping = widgetMapping
        }
    }
}
