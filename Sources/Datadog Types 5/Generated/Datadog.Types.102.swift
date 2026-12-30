public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionAttributes: Hashable, Sendable, JSON.Coded {
        public var connectionTypes: [Datadog.OrgConnectionAttributes.ConnectionTypes]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(connectionTypes: [Datadog.OrgConnectionAttributes.ConnectionTypes], createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.connectionTypes = connectionTypes
            self.createdAt = createdAt
        }
    }
}

extension Datadog.OrgConnectionAttributes.ConnectionTypes {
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

extension Datadog.OrgConnectionAttributes {
    public enum ConnectionTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case metrics
        case audit
        case ciPipelines
        case ciTests
        case other(String)
    }
}
