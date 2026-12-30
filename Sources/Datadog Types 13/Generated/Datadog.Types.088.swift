public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfigMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.RUMArchiveConfigPage

        public init(page: Datadog.RUMArchiveConfigPage) {
            self.page = page
        }
    }
}
