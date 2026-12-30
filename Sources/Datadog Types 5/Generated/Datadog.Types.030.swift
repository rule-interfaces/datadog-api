public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var connectionTypes: [Datadog.OrgConnectionCreateAttributes.ConnectionTypes]

        public init(connectionTypes: [Datadog.OrgConnectionCreateAttributes.ConnectionTypes]) {
            self.connectionTypes = connectionTypes
        }
    }
}

extension Datadog.OrgConnectionCreateAttributes.ConnectionTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "metrics": .metrics
            case "audit": .audit
            case "ci_pipelines": .ciPipelines
            case "ci_tests": .ciTests
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .metrics: "metrics"
        case .audit: "audit"
        case .ciPipelines: "ci_pipelines"
        case .ciTests: "ci_tests"
        case .other(let value): value
        }
    }
}

extension Datadog.OrgConnectionCreateAttributes {
    public enum ConnectionTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case metrics
        case audit
        case ciPipelines
        case ciTests
        case other(String)
    }
}
