public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionAWSSecretsManager: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var region: String
        public let type: Datadog.ActionConnectionAWSSecretsManager.TypeValue

        public init(connectionId: String, region: String) {
            self.connectionId = connectionId
            self.region = region
            self.type = .awsSecretsManager
        }

        private init(connectionId: String, region: String, type: Datadog.ActionConnectionAWSSecretsManager.TypeValue) {
            self.connectionId = connectionId
            self.region = region
            self.type = type
        }
    }
}

extension Datadog.ActionConnectionAWSSecretsManager.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActionConnectionAWSSecretsManager {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsSecretsManager = "aws_secrets_manager"
    }
}
