public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeleteAppsResponseDataItems]?

        public init(data: [Datadog.DeleteAppsResponseDataItems]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeleteAppResponseData?

        public init(data: Datadog.DeleteAppResponseData? = nil) {
            self.data = data
        }
    }
}
