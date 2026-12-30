public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleToggleRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.ReportScheduleToggleRequestAttributes.Status

        public init(status: Datadog.ReportScheduleToggleRequestAttributes.Status) {
            self.status = status
        }
    }
}

extension Datadog.ReportScheduleToggleRequestAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Datadog.ReportScheduleToggleRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
