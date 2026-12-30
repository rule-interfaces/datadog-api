public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ProjectUpdate.TypeValue
        public var attributes: Datadog.ProjectUpdateAttributes?

        public init(attributes: Datadog.ProjectUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .project
        }

        private init(type: Datadog.ProjectUpdate.TypeValue, attributes: Datadog.ProjectUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ProjectUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProjectUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
