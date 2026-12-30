public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNamespacesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSNamespacesResponseData

        public init(data: Datadog.AWSNamespacesResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSEventBridgeCreateResponseData

        public init(data: Datadog.AWSEventBridgeCreateResponseData) {
            self.data = data
        }
    }
}
