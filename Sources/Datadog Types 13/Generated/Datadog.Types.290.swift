public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineClickhouseDestinationCompression: Hashable, Sendable, JSON.Coded {
        indirect case choice(Datadog.ObservabilityPipelineClickhouseDestinationCompression.Choice)
        indirect case observabilityPipelineClickhouseDestinationCompressionObject(Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationCompression.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gzip": .gzip
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "gzip"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationCompression {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("gzip"), .string("none")].contains(json) {
                    return .choice(try Datadog.ObservabilityPipelineClickhouseDestinationCompression.Choice.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["algorithm"]) {
                    return .observabilityPipelineClickhouseDestinationCompressionObject(try Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Datadog.ObservabilityPipelineClickhouseDestinationCompression.Choice.coder.json(value)
                case .observabilityPipelineClickhouseDestinationCompressionObject(let value): try Datadog.ObservabilityPipelineClickhouseDestinationCompressionObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestinationCompression {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case none
        case other(String)
    }
}
