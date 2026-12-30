public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListApplicationKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PartialApplicationKey]?
        public var included: [Datadog.ApplicationKeyResponseIncludedItem]?
        public var meta: Datadog.ApplicationKeyResponseMeta?

        public init(data: [Datadog.PartialApplicationKey]? = nil, included: [Datadog.ApplicationKeyResponseIncludedItem]? = nil, meta: Datadog.ApplicationKeyResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
