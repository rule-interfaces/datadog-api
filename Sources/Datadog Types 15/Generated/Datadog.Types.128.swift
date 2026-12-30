public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotasResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.UsageQuotasResponseMetaPage

        public init(page: Datadog.UsageQuotasResponseMetaPage) {
            self.page = page
        }
    }
}
