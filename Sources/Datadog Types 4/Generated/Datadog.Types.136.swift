public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentPageTarget: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var type: Datadog.IncidentPageTarget.TypeValue

        public init(identifier: String, type: Datadog.IncidentPageTarget.TypeValue) {
            self.identifier = identifier
            self.type = type
        }
    }
}

extension Datadog.IncidentPageTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team_handle": .teamHandle
            case "team_uuid": .teamUuid
            case "user_uuid": .userUuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .teamHandle: "team_handle"
        case .teamUuid: "team_uuid"
        case .userUuid: "user_uuid"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentPageTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case teamHandle
        case teamUuid
        case userUuid
        case other(String)
    }
}
