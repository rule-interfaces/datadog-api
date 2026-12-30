public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanSearchOptions: Hashable, Sendable, JSON.Coded {
        public var includeAttachments: Bool?
        public var timeOffset: Int64?

        public init(includeAttachments: Bool? = nil, timeOffset: Int64? = nil) {
            self.includeAttachments = includeAttachments
            self.timeOffset = timeOffset
        }
    }
}
