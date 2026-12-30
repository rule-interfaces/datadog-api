public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalJobResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.HistoricalJobResponseData?

        @inline(never)
        public init(data: Datadog.HistoricalJobResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnalysisResponseData

        public init(data: Datadog.AnalysisResponseData) {
            self.data = data
        }
    }
}
