public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetScheduleV2: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetScheduleV2Attributes
        public var id: String
        public let type: Datadog.FleetScheduleV2.TypeValue

        public init(attributes: Datadog.FleetScheduleV2Attributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .schedule
        }

        private init(attributes: Datadog.FleetScheduleV2Attributes, id: String, type: Datadog.FleetScheduleV2.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetScheduleV2.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetScheduleV2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
