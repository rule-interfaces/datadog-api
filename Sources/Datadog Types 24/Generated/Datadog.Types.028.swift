public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DowntimeResponseData?
        public var included: [Datadog.DowntimeResponseIncludedItem]?

        public init(data: Datadog.DowntimeResponseData? = nil, included: [Datadog.DowntimeResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
