public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSIntegration: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AWSIntegration.TypeValue
        public var credentials: Datadog.AWSAssumeRole?

        public init(credentials: Datadog.AWSAssumeRole? = nil) {
            self.credentials = credentials
            self.type = .aws
        }

        private init(type: Datadog.AWSIntegration.TypeValue, credentials: Datadog.AWSAssumeRole?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.AWSIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws = "AWS"
    }
}
