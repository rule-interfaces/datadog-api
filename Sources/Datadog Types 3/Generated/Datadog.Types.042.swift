public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var audienceId: String
        public var audienceName: String

        public init(audienceId: String, audienceName: String) {
            self.audienceId = audienceId
            self.audienceName = audienceName
        }
    }
}
