public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyRumRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.SankeyRumQuery
        public let requestType: Datadog.SankeyRumRequest.RequestType

        public init(query: Datadog.SankeyRumQuery) {
            self.query = query
            self.requestType = .sankey
        }

        private init(query: Datadog.SankeyRumQuery, requestType: Datadog.SankeyRumRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.SankeyRumRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.SankeyRumRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sankey
    }
}
