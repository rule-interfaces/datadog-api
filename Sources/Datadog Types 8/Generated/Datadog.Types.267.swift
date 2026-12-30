public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultNetpathDestination: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var ipAddress: String?
        public var port: Int64?

        public init(hostname: String? = nil, ipAddress: String? = nil, port: Int64? = nil) {
            self.hostname = hostname
            self.ipAddress = ipAddress
            self.port = port
        }
    }
}
