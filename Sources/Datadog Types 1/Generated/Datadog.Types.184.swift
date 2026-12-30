public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthPersonaMappingAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var accountIdentifier: String
        public var accountUuid: String
        public var arnPattern: String

        public init(accountIdentifier: String, accountUuid: String, arnPattern: String) {
            self.accountIdentifier = accountIdentifier
            self.accountUuid = accountUuid
            self.arnPattern = arnPattern
        }
    }
}
