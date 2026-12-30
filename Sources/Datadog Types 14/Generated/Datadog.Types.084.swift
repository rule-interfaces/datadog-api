public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScheduleUser.TypeValue
        public var attributes: Datadog.ScheduleUserAttributes?

        public init(id: String, attributes: Datadog.ScheduleUserAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .users
        }

        private init(id: String, type: Datadog.ScheduleUser.TypeValue, attributes: Datadog.ScheduleUserAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ScheduleUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
