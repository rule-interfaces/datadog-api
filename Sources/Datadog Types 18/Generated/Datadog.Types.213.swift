public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum NotebookTemplateVariableAvailableValuesQuery: Hashable, Sendable, JSON.Coded {
        indirect case notebookTemplateVariableAvailableValuesQueryLogRumSpans(Datadog.NotebookTemplateVariableAvailableValuesQueryLogRumSpans)
        indirect case notebookTemplateVariableAvailableValuesQueryMetrics(Datadog.NotebookTemplateVariableAvailableValuesQueryMetrics)
        case other(JSON)
    }
}

extension Datadog.NotebookTemplateVariableAvailableValuesQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["data_source", "search", "group_by"]) {
                    return .notebookTemplateVariableAvailableValuesQueryLogRumSpans(try Datadog.NotebookTemplateVariableAvailableValuesQueryLogRumSpans.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "query"]) {
                    return .notebookTemplateVariableAvailableValuesQueryMetrics(try Datadog.NotebookTemplateVariableAvailableValuesQueryMetrics.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notebookTemplateVariableAvailableValuesQueryLogRumSpans(let value): try Datadog.NotebookTemplateVariableAvailableValuesQueryLogRumSpans.coder.json(value)
                case .notebookTemplateVariableAvailableValuesQueryMetrics(let value): try Datadog.NotebookTemplateVariableAvailableValuesQueryMetrics.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
