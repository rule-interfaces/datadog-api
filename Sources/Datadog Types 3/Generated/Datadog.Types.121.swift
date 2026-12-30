public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleDocsPostmortemSettings: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var parentFolderId: String

        public init(accountId: String, parentFolderId: String) {
            self.accountId = accountId
            self.parentFolderId = parentFolderId
        }
    }
}
