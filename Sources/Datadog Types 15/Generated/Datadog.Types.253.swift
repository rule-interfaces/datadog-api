public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetstats: Hashable, Sendable, JSON.Coded {
        public var hops: Datadog.SyntheticsTestResultNetstatsHops?
        public var jitter: Double?
        public var latency: Datadog.SyntheticsTestResultNetworkLatency?
        public var packetLossPercentage: Double?
        public var packetsReceived: Int64?
        public var packetsSent: Int64?

        public init(
            hops: Datadog.SyntheticsTestResultNetstatsHops? = nil,
            jitter: Double? = nil,
            latency: Datadog.SyntheticsTestResultNetworkLatency? = nil,
            packetLossPercentage: Double? = nil,
            packetsReceived: Int64? = nil,
            packetsSent: Int64? = nil
        ) {
            self.hops = hops
            self.jitter = jitter
            self.latency = latency
            self.packetLossPercentage = packetLossPercentage
            self.packetsReceived = packetsReceived
            self.packetsSent = packetsSent
        }
    }
}
