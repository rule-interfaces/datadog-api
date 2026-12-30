public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum FolderItemResourceIdentifier: Hashable, Sendable, JSON.Coded {
        indirect case folderNotebookResourceIdentifier(Datadog.FolderNotebookResourceIdentifier)
        indirect case folderResourceIdentifier(Datadog.FolderResourceIdentifier)
        case other(JSON)
    }
}

extension Datadog.FolderItemResourceIdentifier {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("notebooks") { return .folderNotebookResourceIdentifier(try Datadog.FolderNotebookResourceIdentifier.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("folders") { return .folderResourceIdentifier(try Datadog.FolderResourceIdentifier.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .folderNotebookResourceIdentifier(let value): try Datadog.FolderNotebookResourceIdentifier.coder.json(value)
                case .folderResourceIdentifier(let value): try Datadog.FolderResourceIdentifier.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
