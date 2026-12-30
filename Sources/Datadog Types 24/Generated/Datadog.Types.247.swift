public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_23
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsFastTestResultAttributes: Hashable, Sendable, JSON.Coded {
        public var device: Datadog.SyntheticsTestResultDevice?
        public var location: Datadog.SyntheticsTestResultLocation?
        public var result: Datadog.SyntheticsFastTestResultDetail?
        public var testSubType: Datadog.SyntheticsFastTestResultAttributes.TestSubType?
        public var testType: Datadog.SyntheticsFastTestResultAttributes.TestType?
        public var testVersion: Int64?

        @inline(never)
        public init(
            device: Datadog.SyntheticsTestResultDevice? = nil,
            location: Datadog.SyntheticsTestResultLocation? = nil,
            result: Datadog.SyntheticsFastTestResultDetail? = nil,
            testSubType: Datadog.SyntheticsFastTestResultAttributes.TestSubType? = nil,
            testType: Datadog.SyntheticsFastTestResultAttributes.TestType? = nil,
            testVersion: Int64? = nil
        ) {
            self.device = device
            self.location = location
            self.result = result
            self.testSubType = testSubType
            self.testType = testType
            self.testVersion = testVersion
        }
    }
}

extension Datadog.SyntheticsFastTestResultAttributes.TestSubType {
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

extension Datadog.SyntheticsFastTestResultAttributes.TestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast-api": .fastApi
            case "fast-browser": .fastBrowser
            case "api": .api
            case "network": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fastApi: "fast-api"
        case .fastBrowser: "fast-browser"
        case .api: "api"
        case .network: "network"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsFastTestResultAttributes {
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

extension Datadog.SyntheticsFastTestResultAttributes {
    public enum TestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fastApi
        case fastBrowser
        case api
        case network
        case other(String)
    }
}
