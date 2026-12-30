public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyNetworkRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.SankeyNetworkQuery
        public let requestType: Datadog.SankeyNetworkRequest.RequestType

        public init(query: Datadog.SankeyNetworkQuery) {
            self.query = query
            self.requestType = .netflowSankey
        }

        private init(query: Datadog.SankeyNetworkQuery, requestType: Datadog.SankeyNetworkRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.SankeyNetworkRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.SankeyNetworkRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case netflowSankey = "netflow_sankey"
    }
}
