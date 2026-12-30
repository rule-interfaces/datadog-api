public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportSchedulePatchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ReportSchedulePatchRequestAttributes
        public let type: Datadog.ReportSchedulePatchRequestData.TypeValue

        public init(attributes: Datadog.ReportSchedulePatchRequestAttributes) {
            self.attributes = attributes
            self.type = .schedule
        }

        private init(attributes: Datadog.ReportSchedulePatchRequestAttributes, type: Datadog.ReportSchedulePatchRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ReportSchedulePatchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ReportSchedulePatchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
