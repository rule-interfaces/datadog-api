public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookUpdateDataAttributes
        public let type: Datadog.NotebookUpdateData.TypeValue

        public init(attributes: Datadog.NotebookUpdateDataAttributes) {
            self.attributes = attributes
            self.type = .notebooks
        }

        private init(attributes: Datadog.NotebookUpdateDataAttributes, type: Datadog.NotebookUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.NotebookUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
