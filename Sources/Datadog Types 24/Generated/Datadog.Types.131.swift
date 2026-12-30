public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunHistoricalJobRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RunHistoricalJobRequestAttributes?
        public var type: String?

        @inline(never)
        public init(attributes: Datadog.RunHistoricalJobRequestAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
