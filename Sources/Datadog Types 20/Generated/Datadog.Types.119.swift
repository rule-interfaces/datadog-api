public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityContextResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EntityContextEntity]
        public var meta: Datadog.EntityContextResponseMeta

        public init(data: [Datadog.EntityContextEntity], meta: Datadog.EntityContextResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
