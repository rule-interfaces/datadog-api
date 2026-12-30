public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleResponseAttributes
        public var id: String
        public let type: Datadog.ReportScheduleResponseData.TypeValue
        public var relationships: Datadog.ReportScheduleResponseRelationships?

        public init(attributes: Datadog.ReportScheduleResponseAttributes, id: String, relationships: Datadog.ReportScheduleResponseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .schedule
        }

        private init(
            attributes: Datadog.ReportScheduleResponseAttributes,
            id: String,
            type: Datadog.ReportScheduleResponseData.TypeValue,
            relationships: Datadog.ReportScheduleResponseRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.ReportScheduleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
