public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum GeneralInvestigationAttributes: Hashable, Sendable, JSON.Coded {
        indirect case generalInvestigationAttributesWithoutTimeBounds(Datadog.GeneralInvestigationAttributesWithoutTimeBounds)
        indirect case generalInvestigationAttributesWithTimeBounds(Datadog.GeneralInvestigationAttributesWithTimeBounds)
        case other(JSON)
    }
}

extension Datadog.GeneralInvestigationAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["description", "start_time", "end_time"]) {
                    return .generalInvestigationAttributesWithTimeBounds(try Datadog.GeneralInvestigationAttributesWithTimeBounds.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["description"]) {
                    return .generalInvestigationAttributesWithoutTimeBounds(try Datadog.GeneralInvestigationAttributesWithoutTimeBounds.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .generalInvestigationAttributesWithoutTimeBounds(let value): try Datadog.GeneralInvestigationAttributesWithoutTimeBounds.coder.json(value)
                case .generalInvestigationAttributesWithTimeBounds(let value): try Datadog.GeneralInvestigationAttributesWithTimeBounds.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
