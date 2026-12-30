public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookCellCreateRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.NotebookCellCreateRequestAttributes
        public let type: Datadog.NotebookCellCreateRequest.TypeValue

        public init(attributes: Datadog.NotebookCellCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .notebookCells
        }

        private init(attributes: Datadog.NotebookCellCreateRequestAttributes, type: Datadog.NotebookCellCreateRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.NotebookCellCreateRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotebookCellCreateRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebookCells = "notebook_cells"
    }
}
