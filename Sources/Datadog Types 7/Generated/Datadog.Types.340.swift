import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackReactionConfig: Hashable, Sendable, JSON.Coded {
        @Named("reactionEmoji")
        public var reactionEmoji: String
        @Named("teamId")
        public var teamId: String

        public init(reactionEmoji: String, teamId: String) {
            self.reactionEmoji = reactionEmoji
            self.teamId = teamId
        }
    }
}
