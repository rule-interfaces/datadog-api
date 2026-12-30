import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionPointsSeries: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var points: [[Datadog.DistributionPointsSeries.Points]]
        @Absent(Datadog.DistributionPointsSeries.TypeValue.distribution)
        public let type: Datadog.DistributionPointsSeries.TypeValue
        public var host: String?
        public var tags: [String]?

        public init(metric: String, points: [[Datadog.DistributionPointsSeries.Points]], host: String? = nil, tags: [String]? = nil) {
            self.metric = metric
            self.points = points
            self.host = host
            self.tags = tags
            self.type = .distribution
        }

        private init(metric: String, points: [[Datadog.DistributionPointsSeries.Points]], type: Datadog.DistributionPointsSeries.TypeValue, host: String?, tags: [String]?) {
            self.metric = metric
            self.points = points
            self.type = type
            self.host = host
            self.tags = tags
        }
    }
}

extension Datadog.DistributionPointsSeries.Points {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Datadog.DistributionPointsSeries.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DistributionPointsSeries {
    public enum Points: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case list([Double])
        case other(JSON)
    }
}

extension Datadog.DistributionPointsSeries {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case distribution
    }
}
