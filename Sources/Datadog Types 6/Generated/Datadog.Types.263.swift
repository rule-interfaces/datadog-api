import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToTeamData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RelationshipToTeamData.TypeValue.team)
        public let type: Datadog.RelationshipToTeamData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .team
        }

        private init(type: Datadog.RelationshipToTeamData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.RelationshipToTeamData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToTeamData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
