public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleListResponseAttributes
        public var id: String
        public let type: Datadog.ReportScheduleListResponseData.TypeValue
        public var relationships: Datadog.ReportScheduleListResponseRelationships?

        public init(attributes: Datadog.ReportScheduleListResponseAttributes, id: String, relationships: Datadog.ReportScheduleListResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .schedule
        }

        private init(
            attributes: Datadog.ReportScheduleListResponseAttributes,
            id: String,
            type: Datadog.ReportScheduleListResponseData.TypeValue,
            relationships: Datadog.ReportScheduleListResponseRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.ReportScheduleListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
