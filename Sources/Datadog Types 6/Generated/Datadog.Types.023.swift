public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectFavorite: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ProjectFavorite.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .projectFavorite
        }

        private init(id: String, type: Datadog.ProjectFavorite.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ProjectFavorite.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProjectFavorite {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectFavorite = "project_favorite"
    }
}
