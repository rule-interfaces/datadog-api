public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AnnotationData]

        public init(data: [Datadog.AnnotationData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnnotationData

        public init(data: Datadog.AnnotationData) {
            self.data = data
        }
    }
}
