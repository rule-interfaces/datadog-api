public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookCreateDataAttributes
        public let type: Datadog.NotebookCreateData.TypeValue

        public init(attributes: Datadog.NotebookCreateDataAttributes) {
            self.attributes = attributes
            self.type = .notebooks
        }

        private init(attributes: Datadog.NotebookCreateDataAttributes, type: Datadog.NotebookCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.NotebookCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
