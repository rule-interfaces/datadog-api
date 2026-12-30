public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleResourceAttributes
        public var id: String
        public let type: Datadog.ReportScheduleResource.TypeValue

        public init(attributes: Datadog.ReportScheduleResourceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .resource
        }

        private init(attributes: Datadog.ReportScheduleResourceAttributes, id: String, type: Datadog.ReportScheduleResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ReportScheduleResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resource
    }
}
