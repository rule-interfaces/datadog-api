public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationDisplay: Hashable, Sendable, JSON.Coded {
        public var bounds: Datadog.AnnotationDisplayBounds?

        public init(bounds: Datadog.AnnotationDisplayBounds? = nil) {
            self.bounds = bounds
        }
    }
}
