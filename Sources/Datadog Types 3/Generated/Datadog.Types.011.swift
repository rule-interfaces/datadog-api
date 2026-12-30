public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMuteResponse: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var end: Int64?
        public var hostname: String?
        public var message: String?

        public init(action: String? = nil, end: Int64? = nil, hostname: String? = nil, message: String? = nil) {
            self.action = action
            self.end = end
            self.hostname = hostname
            self.message = message
        }
    }
}
