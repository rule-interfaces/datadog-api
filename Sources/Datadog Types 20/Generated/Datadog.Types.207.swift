public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetReportScheduleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DatasetReportScheduleResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relationships: Datadog.ReportScheduleResponseRelationships
        public let type: Datadog.DatasetReportScheduleResponseData.TypeValue

        public init(attributes: Datadog.DatasetReportScheduleResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.ReportScheduleResponseRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .schedule
        }

        private init(
            attributes: Datadog.DatasetReportScheduleResponseAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.ReportScheduleResponseRelationships,
            type: Datadog.DatasetReportScheduleResponseData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.DatasetReportScheduleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatasetReportScheduleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
