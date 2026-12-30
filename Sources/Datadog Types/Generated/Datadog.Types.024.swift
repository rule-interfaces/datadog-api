public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.User]?
        public var included: [Datadog.UserResponseIncludedItem]?
        public var meta: Datadog.ResponseMetaAttributes?

        public init(data: [Datadog.User]? = nil, included: [Datadog.UserResponseIncludedItem]? = nil, meta: Datadog.ResponseMetaAttributes? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
