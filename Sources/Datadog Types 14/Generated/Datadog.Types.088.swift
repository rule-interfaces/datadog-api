import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatUserData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SeatUserData.TypeValue.seatUsers)
        public let type: Datadog.SeatUserData.TypeValue
        public var attributes: Datadog.SeatUserDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SeatUserDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .seatUsers
        }

        private init(type: Datadog.SeatUserData.TypeValue, attributes: Datadog.SeatUserDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SeatUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SeatUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case seatUsers = "seat-users"
    }
}
