public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionCohortCriteriaTimeInterval: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RetentionCohortCriteriaTimeInterval.TypeValue
        public var value: Datadog.CalendarInterval

        public init(value: Datadog.CalendarInterval) {
            self.value = value
            self.type = .calendar
        }

        private init(type: Datadog.RetentionCohortCriteriaTimeInterval.TypeValue, value: Datadog.CalendarInterval) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.RetentionCohortCriteriaTimeInterval.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionCohortCriteriaTimeInterval {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case calendar
    }
}
