public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetpathHop: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var ipAddress: String?
        public var reachable: Bool?
        public var rtt: Double?
        public var ttl: Int64?

        public init(hostname: String? = nil, ipAddress: String? = nil, reachable: Bool? = nil, rtt: Double? = nil, ttl: Int64? = nil) {
            self.hostname = hostname
            self.ipAddress = ipAddress
            self.reachable = reachable
            self.rtt = rtt
            self.ttl = ttl
        }
    }
}
