public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListStreamWidgetRequest: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.ListStreamColumn]
        public var query: Datadog.ListStreamQuery
        public let responseFormat: Datadog.ListStreamWidgetRequest.ResponseFormat

        public init(columns: [Datadog.ListStreamColumn], query: Datadog.ListStreamQuery) {
            self.columns = columns
            self.query = query
            self.responseFormat = .eventList
        }

        private init(columns: [Datadog.ListStreamColumn], query: Datadog.ListStreamQuery, responseFormat: Datadog.ListStreamWidgetRequest.ResponseFormat) {
            self.columns = columns
            self.query = query
            self.responseFormat = responseFormat
        }
    }
}

extension Datadog.ListStreamWidgetRequest.ResponseFormat {
    public var description: String { rawValue }
}

extension Datadog.ListStreamWidgetRequest {
    public enum ResponseFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventList = "event_list"
    }
}
