public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendSlackMessageActionCustomizableContent: Hashable, Sendable, JSON.Coded {
        public var includeDescription: Bool?
        public var includeSource: Bool?
        public var mirrorReplies: Bool?
        public var threadTimeline: Bool?

        public init(includeDescription: Bool? = nil, includeSource: Bool? = nil, mirrorReplies: Bool? = nil, threadTimeline: Bool? = nil) {
            self.includeDescription = includeDescription
            self.includeSource = includeSource
            self.mirrorReplies = mirrorReplies
            self.threadTimeline = threadTimeline
        }
    }
}
