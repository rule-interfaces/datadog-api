public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest
            func replace(publicId: String, _ request: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace) async throws(Datadog.Failure) -> Datadog.SyntheticsAPITest
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api: HTTP.Interface {}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/synthetics/tests/api"
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/tests/api"
        \.publicId
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/synthetics/tests/api"
        \.publicId
        HTTP.Body.json(DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.self)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api {
    public enum Request {}
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsAPITestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Status?
        public var subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Subtype?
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
            status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Status? = nil,
            subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Subtype? = nil,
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
            type: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Status?,
            subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Subtype?,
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsAPITestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.V1SyntheticsTestOptions
        public let type: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Status?
        public var subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Subtype?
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
            status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Status? = nil,
            subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Subtype? = nil,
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
            type: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Status?,
            subtype: DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Subtype?,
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Status {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.Subtype {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Status {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.Subtype {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace {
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

extension DatadogContracts14.V1.Synthetics.Tests.Api.Request.Replace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case api
    }
}
