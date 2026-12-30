public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthPersonaMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var accountIdentifier: String
        public var arnPattern: String

        public init(accountIdentifier: String, arnPattern: String) {
            self.accountIdentifier = accountIdentifier
            self.arnPattern = arnPattern
        }
    }
}
