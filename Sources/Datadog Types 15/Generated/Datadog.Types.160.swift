public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.AWSEventBridgeAccountConfiguration]?
        public var isInstalled: Bool?

        public init(accounts: [Datadog.AWSEventBridgeAccountConfiguration]? = nil, isInstalled: Bool? = nil) {
            self.accounts = accounts
            self.isInstalled = isInstalled
        }
    }
}
