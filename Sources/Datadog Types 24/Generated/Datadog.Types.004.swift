public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardEvaluateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AIGuardEvaluateDataResponse

        public init(data: Datadog.AIGuardEvaluateDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PartialAPIKey]?
        public var included: [Datadog.APIKeyResponseIncludedItem]?
        public var meta: Datadog.APIKeysResponseMeta?

        public init(data: [Datadog.PartialAPIKey]? = nil, included: [Datadog.APIKeyResponseIncludedItem]? = nil, meta: Datadog.APIKeysResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
