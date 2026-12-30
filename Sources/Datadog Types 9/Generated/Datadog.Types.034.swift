public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignSeatsUserRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AssignSeatsUserRequestDataAttributes
        public let type: Datadog.AssignSeatsUserRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AssignSeatsUserRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .seatAssignments
        }

        private init(attributes: Datadog.AssignSeatsUserRequestDataAttributes, type: Datadog.AssignSeatsUserRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AssignSeatsUserRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AssignSeatsUserRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case seatAssignments = "seat-assignments"
    }
}
