public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsUpdatePromptVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var envIds: [String]?
        public var labels: [Datadog.LLMObsUpdatePromptVersionDataAttributes.Labels]?

        public init(description: String? = nil, envIds: [String]? = nil, labels: [Datadog.LLMObsUpdatePromptVersionDataAttributes.Labels]? = nil) {
            self.description = description
            self.envIds = envIds
            self.labels = labels
        }
    }
}

extension Datadog.LLMObsUpdatePromptVersionDataAttributes.Labels {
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

extension Datadog.LLMObsUpdatePromptVersionDataAttributes {
    public enum Labels: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case production
        case development
        case other(String)
    }
}
