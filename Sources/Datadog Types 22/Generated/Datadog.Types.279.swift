public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum TimeseriesAnomalyInvestigationFinding: Hashable, Sendable, JSON.Coded {
        indirect case timeseriesAnomalyInvestigationInfluentialTagFinding(Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding)
        indirect case timeseriesAnomalyInvestigationAnomalyFinding(Datadog.TimeseriesAnomalyInvestigationAnomalyFinding)
        case other(JSON)
    }
}

extension Datadog.TimeseriesAnomalyInvestigationFinding {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("influential_tag") {
                    return .timeseriesAnomalyInvestigationInfluentialTagFinding(try Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("anomaly") {
                    return .timeseriesAnomalyInvestigationAnomalyFinding(try Datadog.TimeseriesAnomalyInvestigationAnomalyFinding.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .timeseriesAnomalyInvestigationInfluentialTagFinding(let value): try Datadog.TimeseriesAnomalyInvestigationInfluentialTagFinding.coder.json(value)
                case .timeseriesAnomalyInvestigationAnomalyFinding(let value): try Datadog.TimeseriesAnomalyInvestigationAnomalyFinding.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
