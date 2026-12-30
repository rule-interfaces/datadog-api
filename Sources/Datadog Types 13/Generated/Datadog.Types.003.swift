public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProjectCreateAttributes
        public let type: Datadog.ProjectCreate.TypeValue

        public init(attributes: Datadog.ProjectCreateAttributes) {
            self.attributes = attributes
            self.type = .project
        }

        private init(attributes: Datadog.ProjectCreateAttributes, type: Datadog.ProjectCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ProjectCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProjectCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
