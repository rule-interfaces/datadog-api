public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunnelWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.FunnelQuery
        public let requestType: Datadog.FunnelWidgetRequest.RequestType

        public init(query: Datadog.FunnelQuery) {
            self.query = query
            self.requestType = .funnel
        }

        private init(query: Datadog.FunnelQuery, requestType: Datadog.FunnelWidgetRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.FunnelWidgetRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.FunnelWidgetRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case funnel
    }
}
