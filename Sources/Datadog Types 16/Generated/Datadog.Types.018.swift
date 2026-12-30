public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCustomFrameworkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomFrameworkMetadata

        public init(data: Datadog.CustomFrameworkMetadata) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudInventorySyncConfigResponseData

        public init(data: Datadog.CloudInventorySyncConfigResponseData) {
            self.data = data
        }
    }
}
