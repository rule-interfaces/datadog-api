public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnassignSeatsUserRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UnassignSeatsUserRequestDataAttributes
        public let type: Datadog.UnassignSeatsUserRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.UnassignSeatsUserRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .seatAssignments
        }

        private init(attributes: Datadog.UnassignSeatsUserRequestDataAttributes, type: Datadog.UnassignSeatsUserRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.UnassignSeatsUserRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UnassignSeatsUserRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case seatAssignments = "seat-assignments"
    }
}
