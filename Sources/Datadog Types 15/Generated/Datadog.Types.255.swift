public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultTracerouteHop: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var latency: Datadog.SyntheticsTestResultNetworkLatency?
        public var packetLossPercentage: Double?
        public var packetSize: Int64?
        public var packetsReceived: Int64?
        public var packetsSent: Int64?
        public var resolvedIp: String?
        public var routers: [Datadog.SyntheticsTestResultRouter]?

        public init(
            host: String? = nil,
            latency: Datadog.SyntheticsTestResultNetworkLatency? = nil,
            packetLossPercentage: Double? = nil,
            packetSize: Int64? = nil,
            packetsReceived: Int64? = nil,
            packetsSent: Int64? = nil,
            resolvedIp: String? = nil,
            routers: [Datadog.SyntheticsTestResultRouter]? = nil
        ) {
            self.host = host
            self.latency = latency
            self.packetLossPercentage = packetLossPercentage
            self.packetSize = packetSize
            self.packetsReceived = packetsReceived
            self.packetsSent = packetsSent
            self.resolvedIp = resolvedIp
            self.routers = routers
        }
    }
}
