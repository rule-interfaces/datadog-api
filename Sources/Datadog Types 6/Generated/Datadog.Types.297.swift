public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResourceRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ReportScheduleListResourceRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .resource
        }

        private init(id: String, type: Datadog.ReportScheduleListResourceRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ReportScheduleListResourceRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleListResourceRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resource
    }
}
