public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostListResponse: Hashable, Sendable, JSON.Coded {
        public var hostList: [Datadog.Host]?
        public var totalMatching: Int64?
        public var totalReturned: Int64?

        public init(hostList: [Datadog.Host]? = nil, totalMatching: Int64? = nil, totalReturned: Int64? = nil) {
            self.hostList = hostList
            self.totalMatching = totalMatching
            self.totalReturned = totalReturned
        }
    }
}
