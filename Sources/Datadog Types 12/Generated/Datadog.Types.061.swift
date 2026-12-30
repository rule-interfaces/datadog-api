import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.IncidentUserData.TypeValue.users)
        public let type: Datadog.IncidentUserData.TypeValue
        public var attributes: Datadog.IncidentUserAttributes?
        public var id: String?

        public init(attributes: Datadog.IncidentUserAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(type: Datadog.IncidentUserData.TypeValue, attributes: Datadog.IncidentUserAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.IncidentUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
