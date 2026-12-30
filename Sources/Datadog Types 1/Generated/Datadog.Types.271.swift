public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAssumeRoleUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AWSAssumeRoleUpdate.TypeValue
        public var accountId: String?
        public var generateNewExternalId: Bool?
        public var role: String?

        public init(accountId: String? = nil, generateNewExternalId: Bool? = nil, role: String? = nil) {
            self.accountId = accountId
            self.generateNewExternalId = generateNewExternalId
            self.role = role
            self.type = .awsAssumeRole
        }

        private init(type: Datadog.AWSAssumeRoleUpdate.TypeValue, accountId: String?, generateNewExternalId: Bool?, role: String?) {
            self.type = type
            self.accountId = accountId
            self.generateNewExternalId = generateNewExternalId
            self.role = role
        }
    }
}

extension Datadog.AWSAssumeRoleUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSAssumeRoleUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case awsAssumeRole = "AWSAssumeRole"
    }
}
