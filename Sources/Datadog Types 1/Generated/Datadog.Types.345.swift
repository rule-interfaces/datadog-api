public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionAWSSecretsManagerReference: Hashable, Sendable, JSON.Coded {
        public var secretId: String
        public let type: Datadog.ActionConnectionAWSSecretsManagerReference.TypeValue
        public var key: String?
        public var versionId: String?
        public var versionStage: String?

        public init(secretId: String, key: String? = nil, versionId: String? = nil, versionStage: String? = nil) {
            self.secretId = secretId
            self.key = key
            self.versionId = versionId
            self.versionStage = versionStage
            self.type = .awsSecretsManager
        }

        private init(secretId: String, type: Datadog.ActionConnectionAWSSecretsManagerReference.TypeValue, key: String?, versionId: String?, versionStage: String?) {
            self.secretId = secretId
            self.type = type
            self.key = key
            self.versionId = versionId
            self.versionStage = versionStage
        }
    }
}

extension Datadog.ActionConnectionAWSSecretsManagerReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActionConnectionAWSSecretsManagerReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsSecretsManager = "aws_secrets_manager"
    }
}
