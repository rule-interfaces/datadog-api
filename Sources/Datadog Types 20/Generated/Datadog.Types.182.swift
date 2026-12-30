public import Datadog_Types_1
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum FolderItemData: Hashable, Sendable, JSON.Coded {
        indirect case folderNotebookData(Datadog.FolderNotebookData)
        indirect case folderData(Datadog.FolderData)
        case other(JSON)
    }
}

extension Datadog.FolderItemData {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("notebooks") { return .folderNotebookData(try Datadog.FolderNotebookData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folders") { return .folderData(try Datadog.FolderData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .folderNotebookData(let value): try Datadog.FolderNotebookData.coder.json(value)
                case .folderData(let value): try Datadog.FolderData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
