public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppsDatastoreResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateAppsDatastoreResponseData?

        public init(data: Datadog.CreateAppsDatastoreResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateAppResponseData?

        public init(data: Datadog.CreateAppResponseData? = nil) {
            self.data = data
        }
    }
}
