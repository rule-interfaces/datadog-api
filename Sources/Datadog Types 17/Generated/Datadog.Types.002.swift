public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetSchedulePatch: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.FleetSchedulePatch.TypeValue
        public var attributes: Datadog.FleetSchedulePatchAttributes?

        public init(attributes: Datadog.FleetSchedulePatchAttributes? = nil) {
            self.attributes = attributes
            self.type = .schedule
        }

        private init(type: Datadog.FleetSchedulePatch.TypeValue, attributes: Datadog.FleetSchedulePatchAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.FleetSchedulePatch.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetSchedulePatch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
