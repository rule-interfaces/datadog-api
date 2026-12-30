public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsPaginationMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FeatureFlagsPaginationMetaPage?

        public init(page: Datadog.FeatureFlagsPaginationMetaPage? = nil) {
            self.page = page
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.FleetAccessScopesResponseMetaPage

        public init(page: Datadog.FleetAccessScopesResponseMetaPage) {
            self.page = page
        }
    }
}
