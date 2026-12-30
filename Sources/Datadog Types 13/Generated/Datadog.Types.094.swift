public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationsListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.RUMOperationsListResponseMetaPage?

        public init(page: Datadog.RUMOperationsListResponseMetaPage? = nil) {
            self.page = page
        }
    }
}
