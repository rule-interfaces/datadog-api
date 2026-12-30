public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSyncSelectionStateExternalId: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.TeamSyncSelectionStateExternalId.TypeValue
        public var value: String

        public init(type: Datadog.TeamSyncSelectionStateExternalId.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.TeamSyncSelectionStateExternalId.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "team": .team
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .team: "team"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamSyncSelectionStateExternalId {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case team
        case organization
        case other(String)
    }
}
