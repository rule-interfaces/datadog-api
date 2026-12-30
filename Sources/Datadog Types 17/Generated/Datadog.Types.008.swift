public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListKindCatalogResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.KindData]?
        public var meta: Datadog.KindResponseMeta?

        public init(data: [Datadog.KindData]? = nil, meta: Datadog.KindResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetResourceEvaluationFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetResourceEvaluationFiltersResponseData

        public init(data: Datadog.GetResourceEvaluationFiltersResponseData) {
            self.data = data
        }
    }
}
