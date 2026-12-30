public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnectionDeleteRequestDataItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamConnectionDeleteRequestDataItem.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .teamConnection
        }

        private init(id: String, type: Datadog.TeamConnectionDeleteRequestDataItem.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamConnectionDeleteRequestDataItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamConnectionDeleteRequestDataItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamConnection = "team_connection"
    }
}
