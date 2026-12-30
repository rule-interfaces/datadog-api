public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_16
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFindingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Finding]
        public var meta: Datadog.ListFindingsMeta

        public init(data: [Datadog.Finding], meta: Datadog.ListFindingsMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFindingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DetailedFinding

        public init(data: Datadog.DetailedFinding) {
            self.data = data
        }
    }
}
