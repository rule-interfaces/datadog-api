public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultAttributes: Hashable, Sendable, JSON.Coded {
        public var batch: Datadog.SyntheticsTestResultBatch?
        public var ci: Datadog.SyntheticsTestResultCI?
        public var device: Datadog.SyntheticsTestResultDevice?
        public var git: Datadog.SyntheticsTestResultGit?
        public var location: Datadog.SyntheticsTestResultLocation?
        public var result: Datadog.Indirect<Datadog.SyntheticsTestResultDetail>?
        public var testSubType: Datadog.SyntheticsTestResultAttributes.TestSubType?
        public var testType: Datadog.SyntheticsTestResultAttributes.TestType?

        @inline(never)
        public init(
            batch: Datadog.SyntheticsTestResultBatch? = nil,
            ci: Datadog.SyntheticsTestResultCI? = nil,
            device: Datadog.SyntheticsTestResultDevice? = nil,
            git: Datadog.SyntheticsTestResultGit? = nil,
            location: Datadog.SyntheticsTestResultLocation? = nil,
            result: Datadog.Indirect<Datadog.SyntheticsTestResultDetail>? = nil,
            testSubType: Datadog.SyntheticsTestResultAttributes.TestSubType? = nil,
            testType: Datadog.SyntheticsTestResultAttributes.TestType? = nil
        ) {
            self.batch = batch
            self.ci = ci
            self.device = device
            self.git = git
            self.location = location
            self.result = result
            self.testSubType = testSubType
            self.testType = testType
        }
    }
}

extension Datadog.SyntheticsTestResultAttributes.TestSubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "grpc": .grpc
            case "http": .http
            case "icmp": .icmp
            case "mcp": .mcp
            case "multi": .multi
            case "ssl": .ssl
            case "tcp": .tcp
            case "udp": .udp
            case "websocket": .websocket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .grpc: "grpc"
        case .http: "http"
        case .icmp: "icmp"
        case .mcp: "mcp"
        case .multi: "multi"
        case .ssl: "ssl"
        case .tcp: "tcp"
        case .udp: "udp"
        case .websocket: "websocket"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultAttributes.TestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "browser": .browser
            case "mobile": .mobile
            case "network": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .browser: "browser"
        case .mobile: "mobile"
        case .network: "network"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultAttributes {
    public enum TestSubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case grpc
        case http
        case icmp
        case mcp
        case multi
        case ssl
        case tcp
        case udp
        case websocket
        case other(String)
    }
}

extension Datadog.SyntheticsTestResultAttributes {
    public enum TestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case browser
        case mobile
        case network
        case other(String)
    }
}
