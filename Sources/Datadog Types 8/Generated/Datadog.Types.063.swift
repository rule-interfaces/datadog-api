public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsVariableParser: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SyntheticsVariableParser.TypeValue
        public var value: String?

        public init(type: Datadog.SyntheticsVariableParser.TypeValue, value: String? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.SyntheticsVariableParser.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "raw": .raw
            case "json_path": .jsonPath
            case "regex": .regex
            case "x_path": .xPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .raw: "raw"
        case .jsonPath: "json_path"
        case .regex: "regex"
        case .xPath: "x_path"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsVariableParser {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case raw
        case jsonPath
        case regex
        case xPath
        case other(String)
    }
}
