public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewershipHistorySessionArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ViewershipHistorySessionData]

        public init(data: [Datadog.ViewershipHistorySessionData]) {
            self.data = data
        }
    }
}
