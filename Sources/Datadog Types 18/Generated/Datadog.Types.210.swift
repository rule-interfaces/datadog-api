public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointPlotWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var projection: Datadog.PointPlotProjection
        public var query: Datadog.DataProjectionQuery
        public let requestType: Datadog.PointPlotWidgetRequest.RequestType
        public var limit: Int64?

        public init(projection: Datadog.PointPlotProjection, query: Datadog.DataProjectionQuery, limit: Int64? = nil) {
            self.projection = projection
            self.query = query
            self.limit = limit
            self.requestType = .dataProjection
        }

        private init(projection: Datadog.PointPlotProjection, query: Datadog.DataProjectionQuery, requestType: Datadog.PointPlotWidgetRequest.RequestType, limit: Int64?) {
            self.projection = projection
            self.query = query
            self.requestType = requestType
            self.limit = limit
        }
    }
}

extension Datadog.PointPlotWidgetRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.PointPlotWidgetRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataProjection = "data_projection"
    }
}
