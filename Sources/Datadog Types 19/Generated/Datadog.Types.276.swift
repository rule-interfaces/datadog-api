public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOListWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.SLOListWidgetQuery
        public let requestType: Datadog.SLOListWidgetRequest.RequestType

        public init(query: Datadog.SLOListWidgetQuery) {
            self.query = query
            self.requestType = .sloList
        }

        private init(query: Datadog.SLOListWidgetQuery, requestType: Datadog.SLOListWidgetRequest.RequestType) {
            self.query = query
            self.requestType = requestType
        }
    }
}

extension Datadog.SLOListWidgetRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.SLOListWidgetRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sloList = "slo_list"
    }
}
