public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SeverityOverrideResponseData
        public var meta: Datadog.SeverityOverrideResponseMeta?

        public init(data: Datadog.SeverityOverrideResponseData, meta: Datadog.SeverityOverrideResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
