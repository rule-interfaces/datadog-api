public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.LLMObsPromptTemplate
        public var config: JSON?
        public var description: String?
        public var envIds: [String]?
        public var labels: [Datadog.LLMObsCreatePromptVersionDataAttributes.Labels]?
        public var userVersion: String?

        public init(
            template: Datadog.LLMObsPromptTemplate,
            config: JSON? = nil,
            description: String? = nil,
            envIds: [String]? = nil,
            labels: [Datadog.LLMObsCreatePromptVersionDataAttributes.Labels]? = nil,
            userVersion: String? = nil
        ) {
            self.template = template
            self.config = config
            self.description = description
            self.envIds = envIds
            self.labels = labels
            self.userVersion = userVersion
        }
    }
}

extension Datadog.LLMObsCreatePromptVersionDataAttributes.Labels {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "production": .production
            case "development": .development
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .production: "production"
        case .development: "development"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsCreatePromptVersionDataAttributes {
    public enum Labels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case development
        case other(String)
    }
}
