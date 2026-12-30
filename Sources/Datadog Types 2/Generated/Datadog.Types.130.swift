public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluencePostmortemSettings: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var spaceId: String
        public var parentId: String?

        public init(accountId: String, spaceId: String, parentId: String? = nil) {
            self.accountId = accountId
            self.spaceId = spaceId
            self.parentId = parentId
        }
    }
}
