import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1AWSEventBridgeListResponse: Hashable, Sendable, JSON.Coded {
        public var accounts: [Datadog.V1AWSEventBridgeAccountConfiguration]?
        @Named("isInstalled")
        public var isInstalled: Bool?

        public init(accounts: [Datadog.V1AWSEventBridgeAccountConfiguration]? = nil, isInstalled: Bool? = nil) {
            self.accounts = accounts
            self.isInstalled = isInstalled
        }
    }
}
