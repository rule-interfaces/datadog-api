public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPITest: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsAPITestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: Datadog.SyntheticsAPITest.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: Datadog.SyntheticsAPITest.Status?
        public var subtype: Datadog.SyntheticsAPITest.Subtype?
        public var tags: [String]?

        @inline(never)
        public init(
            config: Datadog.SyntheticsAPITestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.V1SyntheticsTestOptions,
            monitorId: Int64? = nil,
            publicId: String? = nil,
            status: Datadog.SyntheticsAPITest.Status? = nil,
            subtype: Datadog.SyntheticsAPITest.Subtype? = nil,
            tags: [String]? = nil
        ) {
            self.config = config
            self.locations = locations
            self.message = message
            self.name = name
            self.options = options
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.subtype = subtype
            self.tags = tags
            self.type = .api
        }

        private init(
            config: Datadog.SyntheticsAPITestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.V1SyntheticsTestOptions,
            type: Datadog.SyntheticsAPITest.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: Datadog.SyntheticsAPITest.Status?,
            subtype: Datadog.SyntheticsAPITest.Subtype?,
            tags: [String]?
        ) {
            self.config = config
            self.locations = locations
            self.message = message
            self.name = name
            self.options = options
            self.type = type
            self.monitorId = monitorId
            self.publicId = publicId
            self.status = status
            self.subtype = subtype
            self.tags = tags
        }
    }
}

extension Datadog.SyntheticsAPITest.Status {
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

extension Datadog.SyntheticsAPITest.Subtype {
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

extension Datadog.SyntheticsAPITest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAPITest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension Datadog.SyntheticsAPITest {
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

extension Datadog.SyntheticsAPITest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
