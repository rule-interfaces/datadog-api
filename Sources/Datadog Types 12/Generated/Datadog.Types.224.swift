public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum NotebookGlobalTime: Hashable, Sendable, JSON.Coded {
        indirect case notebookRelativeTime(Datadog.NotebookRelativeTime)
        indirect case notebookAbsoluteTime(Datadog.NotebookAbsoluteTime)
        case other(JSON)
    }
}

extension Datadog.NotebookGlobalTime {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["start", "end"]) { return .notebookAbsoluteTime(try Datadog.NotebookAbsoluteTime.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["live_span"]) { return .notebookRelativeTime(try Datadog.NotebookRelativeTime.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notebookRelativeTime(let value): try Datadog.NotebookRelativeTime.coder.json(value)
                case .notebookAbsoluteTime(let value): try Datadog.NotebookAbsoluteTime.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
