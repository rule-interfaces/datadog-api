public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineHttpServerSourceValidTokenPathToToken: Hashable, Sendable, JSON.Coded {
        indirect case choice(Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken.Choice)
        indirect case observabilityPipelineHttpServerSourceValidTokenPathToTokenHeader(Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToTokenHeader)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "path": .path
            case "address": .address
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .path: "path"
        case .address: "address"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("path"), .string("address")].contains(json) {
                    return .choice(try Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken.Choice.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["header"]) {
                    return .observabilityPipelineHttpServerSourceValidTokenPathToTokenHeader(try Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToTokenHeader.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken.Choice.coder.json(value)
                case .observabilityPipelineHttpServerSourceValidTokenPathToTokenHeader(let value): try Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToTokenHeader.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Datadog.ObservabilityPipelineHttpServerSourceValidTokenPathToToken {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case path
        case address
        case other(String)
    }
}
