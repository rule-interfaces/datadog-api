public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookCellResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookCellResponseAttributes
        public var id: String
        public let type: Datadog.NotebookCellResponse.TypeValue

        public init(attributes: Datadog.NotebookCellResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notebookCells
        }

        private init(attributes: Datadog.NotebookCellResponseAttributes, id: String, type: Datadog.NotebookCellResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NotebookCellResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookCellResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebookCells = "notebook_cells"
    }
}
