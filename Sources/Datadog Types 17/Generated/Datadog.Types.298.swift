import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubWebhookTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("githubWebhookTrigger")
        public var githubWebhookTrigger: Datadog.GithubWebhookTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(githubWebhookTrigger: Datadog.GithubWebhookTrigger, startStepNames: [String]? = nil) {
            self.githubWebhookTrigger = githubWebhookTrigger
            self.startStepNames = startStepNames
        }
    }
}
