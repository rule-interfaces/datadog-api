public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var platform: Datadog.SecurityIaCCustomRuleValidationRequestAttributes.Platform
        public var regoQuery: String
        public var sampleFile: String?

        public init(platform: Datadog.SecurityIaCCustomRuleValidationRequestAttributes.Platform, regoQuery: String, sampleFile: String? = nil) {
            self.platform = platform
            self.regoQuery = regoQuery
            self.sampleFile = sampleFile
        }
    }
}

extension Datadog.SecurityIaCCustomRuleValidationRequestAttributes.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ansible": .ansible
            case "cicd": .cicd
            case "cloudformation": .cloudformation
            case "docker_compose": .dockerCompose
            case "dockerfile": .dockerfile
            case "kubernetes": .kubernetes
            case "terraform": .terraform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ansible: "ansible"
        case .cicd: "cicd"
        case .cloudformation: "cloudformation"
        case .dockerCompose: "docker_compose"
        case .dockerfile: "dockerfile"
        case .kubernetes: "kubernetes"
        case .terraform: "terraform"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityIaCCustomRuleValidationRequestAttributes {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ansible
        case cicd
        case cloudformation
        case dockerCompose
        case dockerfile
        case kubernetes
        case terraform
        case other(String)
    }
}
