public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingIngestionSummary: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ErrorTrackingIngestionSummaryAttributes
        public var id: String
        public let type: Datadog.ErrorTrackingIngestionSummary.TypeValue

        public init(attributes: Datadog.ErrorTrackingIngestionSummaryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIngestionSummary
        }

        private init(attributes: Datadog.ErrorTrackingIngestionSummaryAttributes, id: String, type: Datadog.ErrorTrackingIngestionSummary.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ErrorTrackingIngestionSummary.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ErrorTrackingIngestionSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIngestionSummary = "error_tracking_ingestion_summary"
    }
}
