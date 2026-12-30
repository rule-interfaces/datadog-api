public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAFailureRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DORAFailureRequestAttributes

        public init(attributes: Datadog.DORAFailureRequestAttributes) {
            self.attributes = attributes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineOrderResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventPipelineOrderData

        public init(data: Datadog.EventPipelineOrderData) {
            self.data = data
        }
    }
}
