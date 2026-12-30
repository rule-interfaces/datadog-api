public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ListAppsResponseDataItems]?
        public var included: [Datadog.Deployment]?
        public var meta: Datadog.ListAppsResponseMeta?

        public init(data: [Datadog.ListAppsResponseDataItems]? = nil, included: [Datadog.Deployment]? = nil, meta: Datadog.ListAppsResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
