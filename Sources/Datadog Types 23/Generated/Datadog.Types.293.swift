import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPITestStep: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsAssertion]
        public var name: String
        public var request: Datadog.SyntheticsTestRequest
        public var subtype: Datadog.SyntheticsAPITestStep.Subtype
        @Named("allowFailure")
        public var allowFailure: Bool?
        @Named("exitIfSucceed")
        public var exitIfSucceed: Bool?
        @Named("extractedValues")
        public var extractedValues: [Datadog.SyntheticsParsingOptions]?
        @Named("extractedValuesFromScript")
        public var extractedValuesFromScript: String?
        public var id: String?
        @Named("isCritical")
        public var isCritical: Bool?
        public var retry: Datadog.SyntheticsTestOptionsRetry?

        @inline(never)
        public init(
            assertions: [Datadog.SyntheticsAssertion],
            name: String,
            request: Datadog.SyntheticsTestRequest,
            subtype: Datadog.SyntheticsAPITestStep.Subtype,
            allowFailure: Bool? = nil,
            exitIfSucceed: Bool? = nil,
            extractedValues: [Datadog.SyntheticsParsingOptions]? = nil,
            extractedValuesFromScript: String? = nil,
            id: String? = nil,
            isCritical: Bool? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil
        ) {
            self.assertions = assertions
            self.name = name
            self.request = request
            self.subtype = subtype
            self.allowFailure = allowFailure
            self.exitIfSucceed = exitIfSucceed
            self.extractedValues = extractedValues
            self.extractedValuesFromScript = extractedValuesFromScript
            self.id = id
            self.isCritical = isCritical
            self.retry = retry
        }
    }
}

extension Datadog.SyntheticsAPITestStep.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "grpc": .grpc
            case "ssl": .ssl
            case "dns": .dns
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            case "websocket": .websocket
            case "mcp": .mcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .grpc: "grpc"
        case .ssl: "ssl"
        case .dns: "dns"
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .websocket: "websocket"
        case .mcp: "mcp"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAPITestStep {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case grpc
        case ssl
        case dns
        case tcp
        case udp
        case icmp
        case websocket
        case mcp
        case other(String)
    }
}
