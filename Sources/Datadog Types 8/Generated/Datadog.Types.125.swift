public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var accountIdentifier: String
        public var accountUuid: String
        public var subPattern: String
        public var audience: String?
        public var issuerUrl: String?

        public init(accountIdentifier: String, accountUuid: String, subPattern: String, audience: String? = nil, issuerUrl: String? = nil) {
            self.accountIdentifier = accountIdentifier
            self.accountUuid = accountUuid
            self.subPattern = subPattern
            self.audience = audience
            self.issuerUrl = issuerUrl
        }
    }
}
