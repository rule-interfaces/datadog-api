public import Datadog_Types_1
public import Datadog_Types_24
public import JSON

extension Datadog {
    public enum DemInferredJourneyItem: Hashable, Sendable, JSON.Coded {
        indirect case demInferredJourneyIgnoredData(Datadog.DemInferredJourneyIgnoredData)
        indirect case demInferredJourneyCandidateData(Datadog.DemInferredJourneyCandidateData)
        case other(JSON)
    }
}

extension Datadog.DemInferredJourneyItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("journeys") {
                    do throws(JSON.Error) {
                        return .demInferredJourneyIgnoredData(try Datadog.DemInferredJourneyIgnoredData.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("journeys") { return .demInferredJourneyCandidateData(try Datadog.DemInferredJourneyCandidateData.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .demInferredJourneyIgnoredData(let value): try Datadog.DemInferredJourneyIgnoredData.coder.json(value)
                case .demInferredJourneyCandidateData(let value): try Datadog.DemInferredJourneyCandidateData.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
