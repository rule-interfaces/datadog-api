public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1Link: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.ServiceDefinitionV2Dot1Link.TypeValue
        public var url: String
        public var provider: String?

        public init(name: String, type: Datadog.ServiceDefinitionV2Dot1Link.TypeValue, url: String, provider: String? = nil) {
            self.name = name
            self.type = type
            self.url = url
            self.provider = provider
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1Link.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "doc": .doc
            case "repo": .repo
            case "runbook": .runbook
            case "dashboard": .dashboard
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doc: "doc"
        case .repo: "repo"
        case .runbook: "runbook"
        case .dashboard: "dashboard"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1Link {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doc
        case repo
        case runbook
        case dashboard
        case other
        case otherValue(String)
    }
}
