public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelsBulkCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var models: [Datadog.AiGatewayModelCreateAttributes]

        public init(models: [Datadog.AiGatewayModelCreateAttributes]) {
            self.models = models
        }
    }
}
