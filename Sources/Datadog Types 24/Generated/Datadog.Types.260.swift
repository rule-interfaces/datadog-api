public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionCurveWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var query: Datadog.RetentionQuery
        public let requestType: Datadog.RetentionCurveWidgetRequest.RequestType
        public var style: Datadog.RetentionCurveStyle?

        public init(query: Datadog.RetentionQuery, style: Datadog.RetentionCurveStyle? = nil) {
            self.query = query
            self.style = style
            self.requestType = .retentionCurve
        }

        private init(query: Datadog.RetentionQuery, requestType: Datadog.RetentionCurveWidgetRequest.RequestType, style: Datadog.RetentionCurveStyle?) {
            self.query = query
            self.requestType = requestType
            self.style = style
        }
    }
}

extension Datadog.RetentionCurveWidgetRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.RetentionCurveWidgetRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionCurve = "retention_curve"
    }
}
