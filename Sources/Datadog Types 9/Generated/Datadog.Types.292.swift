public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum V1EventsAggregation: Hashable, Sendable, JSON.Coded {
        indirect case choice(Datadog.V1EventsAggregation.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Datadog.V1EventsAggregation.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "cardinality": .cardinality
            case "count": .count
            case "delta": .delta
            case "earliest": .earliest
            case "latest": .latest
            case "max": .max
            case "median": .median
            case "min": .min
            case "most_frequent": .mostFrequent
            case "sum": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .cardinality: "cardinality"
        case .count: "count"
        case .delta: "delta"
        case .earliest: "earliest"
        case .latest: "latest"
        case .max: "max"
        case .median: "median"
        case .min: "min"
        case .mostFrequent: "most_frequent"
        case .sum: "sum"
        case .other(let value): value
        }
    }
}

extension Datadog.V1EventsAggregation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("avg"),
                        .string("cardinality"),
                        .string("count"),
                        .string("delta"),
                        .string("earliest"),
                        .string("latest"),
                        .string("max"),
                        .string("median"),
                        .string("min"),
                        .string("most_frequent"),
                        .string("sum"),
                    ].contains(json)
                {
                    return .choice(try Datadog.V1EventsAggregation.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Datadog.V1EventsAggregation.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Datadog.V1EventsAggregation {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case cardinality
        case count
        case delta
        case earliest
        case latest
        case max
        case median
        case min
        case mostFrequent
        case sum
        case other(String)
    }
}
