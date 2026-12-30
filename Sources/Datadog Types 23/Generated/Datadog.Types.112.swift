public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OutcomesResponseDataItem]
        public var meta: Datadog.OutcomesBatchResponseMeta

        public init(data: [Datadog.OutcomesResponseDataItem], meta: Datadog.OutcomesBatchResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
