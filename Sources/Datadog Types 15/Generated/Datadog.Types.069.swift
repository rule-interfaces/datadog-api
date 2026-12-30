import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsGlobalVariableParseTestOptions: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.SyntheticsGlobalVariableParseTestOptions.TypeValue
        public var field: String?
        @Named("localVariableName")
        public var localVariableName: String?
        public var parser: Datadog.SyntheticsVariableParser?

        public init(type: Datadog.SyntheticsGlobalVariableParseTestOptions.TypeValue, field: String? = nil, localVariableName: String? = nil, parser: Datadog.SyntheticsVariableParser? = nil) {
            self.type = type
            self.field = field
            self.localVariableName = localVariableName
            self.parser = parser
        }
    }
}

extension Datadog.SyntheticsGlobalVariableParseTestOptions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http_body": .httpBody
            case "http_header": .httpHeader
            case "http_status_code": .httpStatusCode
            case "local_variable": .localVariable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpBody: "http_body"
        case .httpHeader: "http_header"
        case .httpStatusCode: "http_status_code"
        case .localVariable: "local_variable"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsGlobalVariableParseTestOptions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpBody
        case httpHeader
        case httpStatusCode
        case localVariable
        case other(String)
    }
}
