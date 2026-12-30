public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PreviewEntityResponseData]

        public init(data: [Datadog.PreviewEntityResponseData]) {
            self.data = data
        }
    }
}
