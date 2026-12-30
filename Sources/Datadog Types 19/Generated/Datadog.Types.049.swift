public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STIXIngestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.STIXIngestResponseData

        public init(data: Datadog.STIXIngestResponseData) {
            self.data = data
        }
    }
}
