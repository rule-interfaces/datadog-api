public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum ExperimentsTargetingRuleCondition: Hashable, Sendable, JSON.Coded {
        indirect case experimentsSavedFilterCondition(Datadog.ExperimentsSavedFilterCondition)
        indirect case experimentsInlineCondition(Datadog.ExperimentsInlineCondition)
        case other(JSON)
    }
}

extension Datadog.ExperimentsTargetingRuleCondition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["attribute", "operator", "value"]) { return .experimentsInlineCondition(try Datadog.ExperimentsInlineCondition.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["saved_filter_id"]) { return .experimentsSavedFilterCondition(try Datadog.ExperimentsSavedFilterCondition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsSavedFilterCondition(let value): try Datadog.ExperimentsSavedFilterCondition.coder.json(value)
                case .experimentsInlineCondition(let value): try Datadog.ExperimentsInlineCondition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
