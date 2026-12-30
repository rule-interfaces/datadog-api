public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DdsqlTabularQueryResponseData
        public var meta: Datadog.DdsqlTabularQueryResponseMeta

        public init(data: Datadog.DdsqlTabularQueryResponseData, meta: Datadog.DdsqlTabularQueryResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
