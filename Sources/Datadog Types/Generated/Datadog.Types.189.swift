public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookCellUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookCellUpdateRequestAttributes
        public var id: String
        public let type: Datadog.NotebookCellUpdateRequest.TypeValue

        public init(attributes: Datadog.NotebookCellUpdateRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notebookCells
        }

        private init(attributes: Datadog.NotebookCellUpdateRequestAttributes, id: String, type: Datadog.NotebookCellUpdateRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.NotebookCellUpdateRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookCellUpdateRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebookCells = "notebook_cells"
    }
}
