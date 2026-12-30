public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FleetAccessScope]
        public var meta: Datadog.FleetAccessScopesResponseMeta

        public init(data: [Datadog.FleetAccessScope], meta: Datadog.FleetAccessScopesResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetAccessScope

        public init(data: Datadog.FleetAccessScope) {
            self.data = data
        }
    }
}
