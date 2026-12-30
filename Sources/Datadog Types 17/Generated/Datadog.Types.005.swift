public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAppVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AppVersion]?
        public var meta: Datadog.ListAppsResponseMeta?

        public init(data: [Datadog.AppVersion]? = nil, meta: Datadog.ListAppsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBlueprintResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BlueprintData?

        public init(data: Datadog.BlueprintData? = nil) {
            self.data = data
        }
    }
}
