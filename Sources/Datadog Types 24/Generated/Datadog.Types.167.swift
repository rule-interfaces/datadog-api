public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_23
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestDetailsWithoutSteps: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsTestConfig?
        public var creator: Datadog.V1Creator?
        public var locations: [String]?
        public var message: String?
        public var monitorId: Int64?
        public var name: String?
        public var options: Datadog.V1SyntheticsTestOptions?
        public var publicId: String?
        public var status: Datadog.SyntheticsTestDetailsWithoutSteps.Status?
        public var subtype: Datadog.SyntheticsTestDetailsWithoutSteps.Subtype?
        public var tags: [String]?
        public var type: Datadog.SyntheticsTestDetailsWithoutSteps.TypeValue?

        @inline(never)
        public init(
            config: Datadog.SyntheticsTestConfig? = nil,
            creator: Datadog.V1Creator? = nil,
            locations: [String]? = nil,
            message: String? = nil,
            monitorId: Int64? = nil,
            name: String? = nil,
            options: Datadog.V1SyntheticsTestOptions? = nil,
            publicId: String? = nil,
            status: Datadog.SyntheticsTestDetailsWithoutSteps.Status? = nil,
            subtype: Datadog.SyntheticsTestDetailsWithoutSteps.Subtype? = nil,
            tags: [String]? = nil,
            type: Datadog.SyntheticsTestDetailsWithoutSteps.TypeValue? = nil
        ) {
            self.config = config
            self.creator = creator
            self.locations = locations
            self.message = message
            self.monitorId = monitorId
            self.name = name
            self.options = options
            self.publicId = publicId
            self.status = status
            self.subtype = subtype
            self.tags = tags
            self.type = type
        }
    }
}

extension Datadog.SyntheticsTestDetailsWithoutSteps.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestDetailsWithoutSteps.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "ssl": .ssl
            case "tcp": .tcp
            case "dns": .dns
            case "multi": .multi
            case "icmp": .icmp
            case "udp": .udp
            case "websocket": .websocket
            case "grpc": .grpc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .ssl: "ssl"
        case .tcp: "tcp"
        case .dns: "dns"
        case .multi: "multi"
        case .icmp: "icmp"
        case .udp: "udp"
        case .websocket: "websocket"
        case .grpc: "grpc"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestDetailsWithoutSteps.TypeValue {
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

extension Datadog.SyntheticsTestDetailsWithoutSteps {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension Datadog.SyntheticsTestDetailsWithoutSteps {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case ssl
        case tcp
        case dns
        case multi
        case icmp
        case udp
        case websocket
        case grpc
        case other(String)
    }
}

extension Datadog.SyntheticsTestDetailsWithoutSteps {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case browser
        case mobile
        case network
        case other(String)
    }
}
