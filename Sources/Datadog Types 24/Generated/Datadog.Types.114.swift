public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesFormulaQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TimeseriesResponse?
        public var errors: String?

        public init(data: Datadog.TimeseriesResponse? = nil, errors: String? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2Array: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TableResultV2Data]

        public init(data: [Datadog.TableResultV2Data]) {
            self.data = data
        }
    }
}
