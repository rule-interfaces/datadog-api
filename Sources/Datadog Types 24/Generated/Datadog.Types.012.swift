public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TimelineCellResource]?

        public init(data: [Datadog.TimelineCellResource]? = nil) {
            self.data = data
        }
    }
}
