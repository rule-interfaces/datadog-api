public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiTestResultFailure: Hashable, Sendable, JSON.Coded {
        public var code: Datadog.SyntheticsApiTestResultFailure.Code?
        public var message: String?

        public init(code: Datadog.SyntheticsApiTestResultFailure.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Datadog.SyntheticsApiTestResultFailure.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BODY_TOO_LARGE": .bodyTooLarge
            case "DENIED": .denied
            case "TOO_MANY_REDIRECTS": .tooManyRedirects
            case "AUTHENTICATION_ERROR": .authenticationError
            case "DECRYPTION": .decryption
            case "INVALID_CHAR_IN_HEADER": .invalidCharInHeader
            case "HEADER_TOO_LARGE": .headerTooLarge
            case "HEADERS_INCOMPATIBLE_CONTENT_LENGTH": .headersIncompatibleContentLength
            case "INVALID_REQUEST": .invalidRequest
            case "REQUIRES_UPDATE": .requiresUpdate
            case "UNESCAPED_CHARACTERS_IN_REQUEST_PATH": .unescapedCharactersInRequestPath
            case "MALFORMED_RESPONSE": .malformedResponse
            case "INCORRECT_ASSERTION": .incorrectAssertion
            case "CONNREFUSED": .connrefused
            case "CONNRESET": .connreset
            case "DNS": .dns
            case "HOSTUNREACH": .hostunreach
            case "NETUNREACH": .netunreach
            case "TIMEOUT": .timeout
            case "SSL": .ssl
            case "OCSP": .ocsp
            case "INVALID_TEST": .invalidTest
            case "TUNNEL": .tunnel
            case "WEBSOCKET": .websocket
            case "UNKNOWN": .unknown
            case "INTERNAL_ERROR": .internalError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bodyTooLarge: "BODY_TOO_LARGE"
        case .denied: "DENIED"
        case .tooManyRedirects: "TOO_MANY_REDIRECTS"
        case .authenticationError: "AUTHENTICATION_ERROR"
        case .decryption: "DECRYPTION"
        case .invalidCharInHeader: "INVALID_CHAR_IN_HEADER"
        case .headerTooLarge: "HEADER_TOO_LARGE"
        case .headersIncompatibleContentLength: "HEADERS_INCOMPATIBLE_CONTENT_LENGTH"
        case .invalidRequest: "INVALID_REQUEST"
        case .requiresUpdate: "REQUIRES_UPDATE"
        case .unescapedCharactersInRequestPath: "UNESCAPED_CHARACTERS_IN_REQUEST_PATH"
        case .malformedResponse: "MALFORMED_RESPONSE"
        case .incorrectAssertion: "INCORRECT_ASSERTION"
        case .connrefused: "CONNREFUSED"
        case .connreset: "CONNRESET"
        case .dns: "DNS"
        case .hostunreach: "HOSTUNREACH"
        case .netunreach: "NETUNREACH"
        case .timeout: "TIMEOUT"
        case .ssl: "SSL"
        case .ocsp: "OCSP"
        case .invalidTest: "INVALID_TEST"
        case .tunnel: "TUNNEL"
        case .websocket: "WEBSOCKET"
        case .unknown: "UNKNOWN"
        case .internalError: "INTERNAL_ERROR"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsApiTestResultFailure {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bodyTooLarge
        case denied
        case tooManyRedirects
        case authenticationError
        case decryption
        case invalidCharInHeader
        case headerTooLarge
        case headersIncompatibleContentLength
        case invalidRequest
        case requiresUpdate
        case unescapedCharactersInRequestPath
        case malformedResponse
        case incorrectAssertion
        case connrefused
        case connreset
        case dns
        case hostunreach
        case netunreach
        case timeout
        case ssl
        case ocsp
        case invalidTest
        case tunnel
        case websocket
        case unknown
        case internalError
        case other(String)
    }
}
