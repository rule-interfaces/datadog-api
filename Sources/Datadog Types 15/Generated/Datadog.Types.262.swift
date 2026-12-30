public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyRequestDataStreams: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.TopologyQueryDataStreams?
        public var requestType: String?

        public init(query: Datadog.TopologyQueryDataStreams? = nil, requestType: String? = nil) {
            self.query = query
            self.requestType = requestType
        }
    }
}
