public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRestriction: Hashable, Sendable, JSON.Coded {
        public var endDay: Datadog.TimeRestriction.EndDay?
        public var endTime: String?
        public var startDay: Datadog.TimeRestriction.StartDay?
        public var startTime: String?

        public init(endDay: Datadog.TimeRestriction.EndDay? = nil, endTime: String? = nil, startDay: Datadog.TimeRestriction.StartDay? = nil, startTime: String? = nil) {
            self.endDay = endDay
            self.endTime = endTime
            self.startDay = startDay
            self.startTime = startTime
        }
    }
}

extension Datadog.TimeRestriction.EndDay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            case "sunday": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .sunday: "sunday"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeRestriction.StartDay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monday": .monday
            case "tuesday": .tuesday
            case "wednesday": .wednesday
            case "thursday": .thursday
            case "friday": .friday
            case "saturday": .saturday
            case "sunday": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "monday"
        case .tuesday: "tuesday"
        case .wednesday: "wednesday"
        case .thursday: "thursday"
        case .friday: "friday"
        case .saturday: "saturday"
        case .sunday: "sunday"
        case .other(let value): value
        }
    }
}

extension Datadog.TimeRestriction {
    public enum EndDay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}

extension Datadog.TimeRestriction {
    public enum StartDay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
