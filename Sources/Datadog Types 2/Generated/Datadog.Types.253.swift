public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataRelationshipsTeamsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.DataRelationshipsTeamsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .teams
        }

        private init(id: String, type: Datadog.DataRelationshipsTeamsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DataRelationshipsTeamsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DataRelationshipsTeamsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams
    }
}
