import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeTimeSlotRecurrenceRequest: Hashable, Sendable, JSON.Coded {
        public var frequency: Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Frequency
        public var end: Datadog.SyntheticsDowntimeTimeSlotDate?
        public var interval: Int64?
        @Named("weekdayPositions")
        public var weekdayPositions: [Int64]?
        public var weekdays: [Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Weekdays]?

        public init(
            frequency: Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Frequency,
            end: Datadog.SyntheticsDowntimeTimeSlotDate? = nil,
            interval: Int64? = nil,
            weekdayPositions: [Int64]? = nil,
            weekdays: [Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Weekdays]? = nil
        ) {
            self.frequency = frequency
            self.end = end
            self.interval = interval
            self.weekdayPositions = weekdayPositions
            self.weekdays = weekdays
        }
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            case "MONTHLY": .monthly
            case "YEARLY": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .monthly: "MONTHLY"
        case .yearly: "YEARLY"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest.Weekdays {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MO": .mo
            case "TU": .tu
            case "WE": .we
            case "TH": .th
            case "FR": .fr
            case "SA": .sa
            case "SU": .su
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mo: "MO"
        case .tu: "TU"
        case .we: "WE"
        case .th: "TH"
        case .fr: "FR"
        case .sa: "SA"
        case .su: "SU"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case yearly
        case other(String)
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceRequest {
    public enum Weekdays: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mo
        case tu
        case we
        case th
        case fr
        case sa
        case su
        case other(String)
    }
}
