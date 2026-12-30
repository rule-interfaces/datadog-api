public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSDelegateAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPSTSDelegateAccount?

        public init(data: Datadog.GCPSTSDelegateAccount? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatAppNamedSpaceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatAppNamedSpaceResponseData

        public init(data: Datadog.GoogleChatAppNamedSpaceResponseData) {
            self.data = data
        }
    }
}
