public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSEventBridgeDeleteResponseData

        public init(data: Datadog.AWSEventBridgeDeleteResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNewExternalIDResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSNewExternalIDResponseData

        public init(data: Datadog.AWSNewExternalIDResponseData) {
            self.data = data
        }
    }
}
