public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSTagFilter: Hashable, Sendable, JSON.Coded {
        public var namespace: Datadog.AWSTagFilter.Namespace?
        public var tagFilterStr: String?

        public init(namespace: Datadog.AWSTagFilter.Namespace? = nil, tagFilterStr: String? = nil) {
            self.namespace = namespace
            self.tagFilterStr = tagFilterStr
        }
    }
}

extension Datadog.AWSTagFilter.Namespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elb": .elb
            case "application_elb": .applicationElb
            case "sqs": .sqs
            case "rds": .rds
            case "custom": .custom
            case "network_elb": .networkElb
            case "lambda": .lambda
            case "step_functions": .stepFunctions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elb: "elb"
        case .applicationElb: "application_elb"
        case .sqs: "sqs"
        case .rds: "rds"
        case .custom: "custom"
        case .networkElb: "network_elb"
        case .lambda: "lambda"
        case .stepFunctions: "step_functions"
        case .other(let value): value
        }
    }
}

extension Datadog.AWSTagFilter {
    public enum Namespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elb
        case applicationElb
        case sqs
        case rds
        case custom
        case networkElb
        case lambda
        case stepFunctions
        case other(String)
    }
}
