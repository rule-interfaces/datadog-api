public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummaryAvailableFieldsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UsageSummaryAvailableFieldsBody?

        public init(data: Datadog.UsageSummaryAvailableFieldsBody? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAttributionTypesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UsageAttributionTypesBody?

        public init(data: Datadog.UsageAttributionTypesBody? = nil) {
            self.data = data
        }
    }
}
