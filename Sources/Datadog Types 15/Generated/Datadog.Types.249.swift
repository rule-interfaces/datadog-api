import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeTimeSlotRecurrenceResponse: Hashable, Sendable, JSON.Coded {
        public var frequency: Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Frequency
        public var interval: Int64
        public var weekdays: [Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Weekdays]
        public var end: Datadog.SyntheticsDowntimeTimeSlotDate?
        public var until: Datadog.SyntheticsDowntimeTimeSlotDate?
        @Named("weekdayPositions")
        public var weekdayPositions: [Int64]?

        public init(
            frequency: Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Frequency,
            interval: Int64,
            weekdays: [Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Weekdays],
            end: Datadog.SyntheticsDowntimeTimeSlotDate? = nil,
            until: Datadog.SyntheticsDowntimeTimeSlotDate? = nil,
            weekdayPositions: [Int64]? = nil
        ) {
            self.frequency = frequency
            self.interval = interval
            self.weekdays = weekdays
            self.end = end
            self.until = until
            self.weekdayPositions = weekdayPositions
        }
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Frequency {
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

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse.Weekdays {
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

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case yearly
        case other(String)
    }
}

extension Datadog.SyntheticsDowntimeTimeSlotRecurrenceResponse {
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
