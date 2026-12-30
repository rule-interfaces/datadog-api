public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTarget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamTarget.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .teams
        }

        private init(id: String, type: Datadog.TeamTarget.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teams
    }
}
