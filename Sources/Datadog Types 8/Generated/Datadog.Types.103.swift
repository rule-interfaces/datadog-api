public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteTest: Hashable, Sendable, JSON.Coded {
        public var publicId: String
        public var alertingCriticality: Datadog.SyntheticsSuiteTest.AlertingCriticality?

        public init(publicId: String, alertingCriticality: Datadog.SyntheticsSuiteTest.AlertingCriticality? = nil) {
            self.publicId = publicId
            self.alertingCriticality = alertingCriticality
        }
    }
}

extension Datadog.SyntheticsSuiteTest.AlertingCriticality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ignore": .ignore
            case "critical": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignore: "ignore"
        case .critical: "critical"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsSuiteTest {
    public enum AlertingCriticality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case critical
        case other(String)
    }
}
