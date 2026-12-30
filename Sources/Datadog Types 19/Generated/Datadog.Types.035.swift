public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleCreateRequestAttributes
        public let type: Datadog.ReportScheduleCreateRequestData.TypeValue

        public init(attributes: Datadog.ReportScheduleCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .schedule
        }

        private init(attributes: Datadog.ReportScheduleCreateRequestAttributes, type: Datadog.ReportScheduleCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ReportScheduleCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
