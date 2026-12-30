public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrintReportRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PrintReportRequestAttributes
        public let type: Datadog.PrintReportRequestData.TypeValue

        public init(attributes: Datadog.PrintReportRequestAttributes) {
            self.attributes = attributes
            self.type = .report
        }

        private init(attributes: Datadog.PrintReportRequestAttributes, type: Datadog.PrintReportRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PrintReportRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PrintReportRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case report
    }
}
