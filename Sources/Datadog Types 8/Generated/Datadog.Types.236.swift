public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDnsResolution: Hashable, Sendable, JSON.Coded {
        public var attempts: [[String: String]]?
        public var resolvedIp: String?
        public var resolvedPort: String?
        public var server: String?

        public init(attempts: [[String: String]]? = nil, resolvedIp: String? = nil, resolvedPort: String? = nil, server: String? = nil) {
            self.attempts = attempts
            self.resolvedIp = resolvedIp
            self.resolvedPort = resolvedPort
            self.server = server
        }
    }
}
