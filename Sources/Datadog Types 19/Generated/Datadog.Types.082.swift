public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiMultistepSubtestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsApiMultistepSubtestData]?

        public init(data: [Datadog.SyntheticsApiMultistepSubtestData]? = nil) {
            self.data = data
        }
    }
}
