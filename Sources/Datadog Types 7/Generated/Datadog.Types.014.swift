public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceCheck: Hashable, Sendable, JSON.Coded {
        public var check: String
        public var hostName: String
        public var status: Int32
        public var tags: [String]
        public var message: String?
        public var timestamp: Int64?

        public init(check: String, hostName: String, status: Int32, tags: [String], message: String? = nil, timestamp: Int64? = nil) {
            self.check = check
            self.hostName = hostName
            self.status = status
            self.tags = tags
            self.message = message
            self.timestamp = timestamp
        }
    }
}
