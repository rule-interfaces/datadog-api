public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoverageSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CoverageSummaryData?

        public init(data: Datadog.CoverageSummaryData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCoverageResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FilesCoverageData?

        public init(data: Datadog.FilesCoverageData? = nil) {
            self.data = data
        }
    }
}
