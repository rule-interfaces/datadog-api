import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackTrigger: Hashable, Sendable, JSON.Coded {
        @Named("reactionTriggers")
        public var reactionTriggers: [Datadog.SlackReactionConfig]?

        public init(reactionTriggers: [Datadog.SlackReactionConfig]? = nil) {
            self.reactionTriggers = reactionTriggers
        }
    }
}
