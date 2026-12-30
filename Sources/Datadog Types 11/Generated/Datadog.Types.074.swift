public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentsPaginationMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.EnvironmentsPaginationMetaPage?

        public init(page: Datadog.EnvironmentsPaginationMetaPage? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagHistoryPaginationMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FeatureFlagHistoryPaginationMetaPage?

        public init(page: Datadog.FeatureFlagHistoryPaginationMetaPage? = nil) {
            self.page = page
        }
    }
}
