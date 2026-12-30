public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyIncludedHostAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var ipAddress: String?

        public init(hostname: String? = nil, ipAddress: String? = nil) {
            self.hostname = hostname
            self.ipAddress = ipAddress
        }
    }
}
