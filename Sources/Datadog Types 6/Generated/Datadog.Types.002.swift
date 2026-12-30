public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ProjectRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .project
        }

        private init(id: String, type: Datadog.ProjectRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProjectRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProjectRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
