public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAssumeRole: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var role: String
        public let type: Datadog.AWSAssumeRole.TypeValue
        public var externalId: String?
        public var principalId: String?

        public init(accountId: String, role: String, externalId: String? = nil, principalId: String? = nil) {
            self.accountId = accountId
            self.role = role
            self.externalId = externalId
            self.principalId = principalId
            self.type = .awsAssumeRole
        }

        private init(accountId: String, role: String, type: Datadog.AWSAssumeRole.TypeValue, externalId: String?, principalId: String?) {
            self.accountId = accountId
            self.role = role
            self.type = type
            self.externalId = externalId
            self.principalId = principalId
        }
    }
}

extension Datadog.AWSAssumeRole.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSAssumeRole {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsAssumeRole = "AWSAssumeRole"
    }
}
