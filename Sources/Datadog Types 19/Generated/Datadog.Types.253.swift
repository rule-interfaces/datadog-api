public import Datadog_Types_1
public import Datadog_Types_14
public import JSON

extension Datadog {
    public enum SLOCountDefinition: Hashable, Sendable, JSON.Coded {
        indirect case sloCountDefinitionWithTotalEventsFormula(Datadog.SLOCountDefinitionWithTotalEventsFormula)
        indirect case sloCountDefinitionWithBadEventsFormula(Datadog.SLOCountDefinitionWithBadEventsFormula)
        case other(JSON)
    }
}

extension Datadog.SLOCountDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["good_events_formula", "total_events_formula", "queries"]) {
                    return .sloCountDefinitionWithTotalEventsFormula(try Datadog.SLOCountDefinitionWithTotalEventsFormula.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["good_events_formula", "bad_events_formula", "queries"]) {
                    return .sloCountDefinitionWithBadEventsFormula(try Datadog.SLOCountDefinitionWithBadEventsFormula.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sloCountDefinitionWithTotalEventsFormula(let value): try Datadog.SLOCountDefinitionWithTotalEventsFormula.coder.json(value)
                case .sloCountDefinitionWithBadEventsFormula(let value): try Datadog.SLOCountDefinitionWithBadEventsFormula.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
