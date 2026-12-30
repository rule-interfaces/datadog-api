public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTest: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsNetworkTestConfig
        public var locations: [String]
        public var message: String
        public var name: String
        public var options: Datadog.SyntheticsTestOptions
        public let type: Datadog.SyntheticsNetworkTest.TypeValue
        public var monitorId: Int64?
        public var publicId: String?
        public var status: Datadog.SyntheticsNetworkTest.Status?
        public var subtype: Datadog.SyntheticsNetworkTest.Subtype?
        public var tags: [String]?

        public init(
            config: Datadog.SyntheticsNetworkTestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.SyntheticsTestOptions,
            monitorId: Int64? = nil,
            publicId: String? = nil,
            status: Datadog.SyntheticsNetworkTest.Status? = nil,
            subtype: Datadog.SyntheticsNetworkTest.Subtype? = nil,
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
            self.type = .network
        }

        private init(
            config: Datadog.SyntheticsNetworkTestConfig,
            locations: [String],
            message: String,
            name: String,
            options: Datadog.SyntheticsTestOptions,
            type: Datadog.SyntheticsNetworkTest.TypeValue,
            monitorId: Int64?,
            publicId: String?,
            status: Datadog.SyntheticsNetworkTest.Status?,
            subtype: Datadog.SyntheticsNetworkTest.Subtype?,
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

extension Datadog.SyntheticsNetworkTest.Status {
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

extension Datadog.SyntheticsNetworkTest.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsNetworkTest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkTest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case paused
        case other(String)
    }
}

extension Datadog.SyntheticsNetworkTest {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case icmp
        case other(String)
    }
}

extension Datadog.SyntheticsNetworkTest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case network
    }
}
