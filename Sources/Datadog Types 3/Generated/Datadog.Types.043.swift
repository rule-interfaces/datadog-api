public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleChatTargetAudienceUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var audienceId: String?
        public var audienceName: String?

        public init(audienceId: String? = nil, audienceName: String? = nil) {
            self.audienceId = audienceId
            self.audienceName = audienceName
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyServiceAttributes: Hashable, Sendable, JSON.Coded {
        public var tags: [String]?

        public init(tags: [String]? = nil) {
            self.tags = tags
        }
    }
}
