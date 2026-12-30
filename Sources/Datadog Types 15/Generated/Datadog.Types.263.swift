public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyRequestServiceMap: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.TopologyQueryServiceMap?
        public var requestType: String?

        public init(query: Datadog.TopologyQueryServiceMap? = nil, requestType: String? = nil) {
            self.query = query
            self.requestType = requestType
        }
    }
}
