public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAppsDatastoreItemResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PutAppsDatastoreItemResponseData]

        public init(data: [Datadog.PutAppsDatastoreItemResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegisterAppKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AppKeyRegistrationData?

        public init(data: Datadog.AppKeyRegistrationData? = nil) {
            self.data = data
        }
    }
}
