public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsParsingOptions: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var name: String?
        public var parser: Datadog.SyntheticsVariableParser?
        public var secure: Bool?
        public var type: Datadog.SyntheticsParsingOptions.TypeValue?

        public init(field: String? = nil, name: String? = nil, parser: Datadog.SyntheticsVariableParser? = nil, secure: Bool? = nil, type: Datadog.SyntheticsParsingOptions.TypeValue? = nil) {
            self.field = field
            self.name = name
            self.parser = parser
            self.secure = secure
            self.type = type
        }
    }
}

extension Datadog.SyntheticsParsingOptions.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grpc_message": .grpcMessage
            case "grpc_metadata": .grpcMetadata
            case "http_body": .httpBody
            case "http_header": .httpHeader
            case "http_status_code": .httpStatusCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grpcMessage: "grpc_message"
        case .grpcMetadata: "grpc_metadata"
        case .httpBody: "http_body"
        case .httpHeader: "http_header"
        case .httpStatusCode: "http_status_code"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsParsingOptions {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grpcMessage
        case grpcMetadata
        case httpBody
        case httpHeader
        case httpStatusCode
        case other(String)
    }
}
