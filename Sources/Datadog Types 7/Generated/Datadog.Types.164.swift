public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Link: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.ServiceDefinitionV2Link.TypeValue
        public var url: String

        public init(name: String, type: Datadog.ServiceDefinitionV2Link.TypeValue, url: String) {
            self.name = name
            self.type = type
            self.url = url
        }
    }
}

extension Datadog.ServiceDefinitionV2Link.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "doc": .doc
            case "wiki": .wiki
            case "runbook": .runbook
            case "url": .url
            case "repo": .repo
            case "dashboard": .dashboard
            case "oncall": .oncall
            case "code": .code
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doc: "doc"
        case .wiki: "wiki"
        case .runbook: "runbook"
        case .url: "url"
        case .repo: "repo"
        case .dashboard: "dashboard"
        case .oncall: "oncall"
        case .code: "code"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceDefinitionV2Link {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doc
        case wiki
        case runbook
        case url
        case repo
        case dashboard
        case oncall
        case code
        case link
        case other(String)
    }
}
