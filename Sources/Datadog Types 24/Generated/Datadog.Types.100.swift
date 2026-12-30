public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPagesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OnCallPageData]
        public var included: [Datadog.OnCallPagesIncluded]?
        public var meta: Datadog.SchedulesResponseMeta?

        public init(data: [Datadog.OnCallPageData], included: [Datadog.OnCallPagesIncluded]? = nil, meta: Datadog.SchedulesResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
