public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnnotationCreateAttributes
        public let type: Datadog.AnnotationRequestData.TypeValue

        public init(attributes: Datadog.AnnotationCreateAttributes) {
            self.attributes = attributes
            self.type = .annotation
        }

        private init(attributes: Datadog.AnnotationCreateAttributes, type: Datadog.AnnotationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AnnotationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnnotationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotation
    }
}
