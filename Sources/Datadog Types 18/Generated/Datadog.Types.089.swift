public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PageAnnotationsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PageAnnotationsAttributes
        public var id: String
        public let type: Datadog.PageAnnotationsData.TypeValue

        public init(attributes: Datadog.PageAnnotationsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .pageAnnotations
        }

        private init(attributes: Datadog.PageAnnotationsAttributes, id: String, type: Datadog.PageAnnotationsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PageAnnotationsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PageAnnotationsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pageAnnotations = "page_annotations"
    }
}
