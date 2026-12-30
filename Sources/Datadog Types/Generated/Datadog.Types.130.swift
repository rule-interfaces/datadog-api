public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookResponseDataAttributes
        public var id: Int64
        public let type: Datadog.NotebookResponseData.TypeValue

        public init(attributes: Datadog.NotebookResponseDataAttributes, id: Int64) {
            self.attributes = attributes
            self.id = id
            self.type = .notebooks
        }

        private init(attributes: Datadog.NotebookResponseDataAttributes, id: Int64, type: Datadog.NotebookResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NotebookResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
