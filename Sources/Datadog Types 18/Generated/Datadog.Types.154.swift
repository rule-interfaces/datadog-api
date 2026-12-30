public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemCell: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PostmortemCellAttributes
        public let type: Datadog.PostmortemCell.TypeValue

        public init(attributes: Datadog.PostmortemCellAttributes) {
            self.attributes = attributes
            self.type = .notebookCells
        }

        private init(attributes: Datadog.PostmortemCellAttributes, type: Datadog.PostmortemCell.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PostmortemCell.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PostmortemCell {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebookCells = "notebook_cells"
    }
}
