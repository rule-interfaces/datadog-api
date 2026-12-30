public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSessionsMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.RUMArchiveSessionsPage

        public init(page: Datadog.RUMArchiveSessionsPage) {
            self.page = page
        }
    }
}
