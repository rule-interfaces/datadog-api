public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabProjectAttributes
        public var id: String
        public let type: Datadog.ModelLabProjectData.TypeValue

        public init(attributes: Datadog.ModelLabProjectAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .projects
        }

        private init(attributes: Datadog.ModelLabProjectAttributes, id: String, type: Datadog.ModelLabProjectData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabProjectData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabProjectData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
