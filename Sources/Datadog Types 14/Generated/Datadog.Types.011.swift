public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleToggleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportScheduleToggleRequestAttributes
        public let type: Datadog.ReportScheduleToggleRequestData.TypeValue

        public init(attributes: Datadog.ReportScheduleToggleRequestAttributes) {
            self.attributes = attributes
            self.type = .schedule
        }

        private init(attributes: Datadog.ReportScheduleToggleRequestAttributes, type: Datadog.ReportScheduleToggleRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ReportScheduleToggleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportScheduleToggleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
