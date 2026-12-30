public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebooksResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebooksResponseDataAttributes
        public var id: Int64
        public let type: Datadog.NotebooksResponseData.TypeValue

        public init(attributes: Datadog.NotebooksResponseDataAttributes, id: Int64) {
            self.attributes = attributes
            self.id = id
            self.type = .notebooks
        }

        private init(attributes: Datadog.NotebooksResponseDataAttributes, id: Int64, type: Datadog.NotebooksResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NotebooksResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebooksResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
