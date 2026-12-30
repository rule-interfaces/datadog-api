public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppKeyRegistrationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AppKeyRegistrationData]?
        public var meta: Datadog.ListAppKeyRegistrationsResponseMeta?

        public init(data: [Datadog.AppKeyRegistrationData]? = nil, meta: Datadog.ListAppKeyRegistrationsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
