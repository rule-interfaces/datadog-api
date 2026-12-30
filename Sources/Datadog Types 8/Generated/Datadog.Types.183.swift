public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTestRequest: Hashable, Sendable, JSON.Coded {
        public var e2eQueries: Int64
        public var host: String
        public var maxTtl: Int64
        public var tracerouteQueries: Int64
        public var destinationService: String?
        public var port: Int64?
        public var sourceService: String?
        public var tcpMethod: Datadog.SyntheticsNetworkTestRequest.TcpMethod?
        public var timeout: Int64?

        public init(
            e2eQueries: Int64,
            host: String,
            maxTtl: Int64,
            tracerouteQueries: Int64,
            destinationService: String? = nil,
            port: Int64? = nil,
            sourceService: String? = nil,
            tcpMethod: Datadog.SyntheticsNetworkTestRequest.TcpMethod? = nil,
            timeout: Int64? = nil
        ) {
            self.e2eQueries = e2eQueries
            self.host = host
            self.maxTtl = maxTtl
            self.tracerouteQueries = tracerouteQueries
            self.destinationService = destinationService
            self.port = port
            self.sourceService = sourceService
            self.tcpMethod = tcpMethod
            self.timeout = timeout
        }
    }
}

extension Datadog.SyntheticsNetworkTestRequest.TcpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefer_sack": .preferSack
            case "syn": .syn
            case "sack": .sack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferSack: "prefer_sack"
        case .syn: "syn"
        case .sack: "sack"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsNetworkTestRequest {
    public enum TcpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferSack
        case syn
        case sack
        case other(String)
    }
}
