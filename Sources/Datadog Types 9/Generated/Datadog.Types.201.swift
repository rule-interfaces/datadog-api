public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AWSIntegrationUpdate.TypeValue
        public var credentials: Datadog.AWSAssumeRoleUpdate?

        public init(credentials: Datadog.AWSAssumeRoleUpdate? = nil) {
            self.credentials = credentials
            self.type = .aws
        }

        private init(type: Datadog.AWSIntegrationUpdate.TypeValue, credentials: Datadog.AWSAssumeRoleUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.AWSIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws = "AWS"
    }
}
