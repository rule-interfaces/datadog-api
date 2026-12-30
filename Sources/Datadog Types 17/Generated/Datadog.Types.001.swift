public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetScheduleCreateAttributes
        public let type: Datadog.FleetScheduleCreate.TypeValue

        public init(attributes: Datadog.FleetScheduleCreateAttributes) {
            self.attributes = attributes
            self.type = .schedule
        }

        private init(attributes: Datadog.FleetScheduleCreateAttributes, type: Datadog.FleetScheduleCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FleetScheduleCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetScheduleCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
