public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSyncData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamSyncAttributes
        public let type: Datadog.TeamSyncData.TypeValue
        public var id: String?

        public init(attributes: Datadog.TeamSyncAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .teamSyncBulk
        }

        private init(attributes: Datadog.TeamSyncAttributes, type: Datadog.TeamSyncData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.TeamSyncData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamSyncData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSyncBulk = "team_sync_bulk"
    }
}
