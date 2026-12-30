public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderNotebookData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FolderNotebookAttributes
        public var id: String
        public let type: Datadog.FolderNotebookData.TypeValue

        public init(attributes: Datadog.FolderNotebookAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .notebooks
        }

        private init(attributes: Datadog.FolderNotebookAttributes, id: String, type: Datadog.FolderNotebookData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FolderNotebookData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FolderNotebookData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notebooks
    }
}
