public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum NotebookUpdateCell: Hashable, Sendable, JSON.Coded {
        indirect case notebookCellCreateRequest(Datadog.NotebookCellCreateRequest)
        indirect case notebookCellUpdateRequest(Datadog.NotebookCellUpdateRequest)
        case other(JSON)
    }
}

extension Datadog.NotebookUpdateCell {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("notebook_cells") {
                    do throws(JSON.Error) {
                        return .notebookCellUpdateRequest(try Datadog.NotebookCellUpdateRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("notebook_cells") { return .notebookCellCreateRequest(try Datadog.NotebookCellCreateRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notebookCellCreateRequest(let value): try Datadog.NotebookCellCreateRequest.coder.json(value)
                case .notebookCellUpdateRequest(let value): try Datadog.NotebookCellUpdateRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
