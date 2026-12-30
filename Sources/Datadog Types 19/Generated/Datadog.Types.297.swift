import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("slackTrigger")
        public var slackTrigger: Datadog.SlackTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(slackTrigger: Datadog.SlackTrigger, startStepNames: [String]? = nil) {
            self.slackTrigger = slackTrigger
            self.startStepNames = startStepNames
        }
    }
}
