public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingSkipReasonExplanation: Hashable, Sendable, JSON.Coded {
        public var meaning: String
        public var link: Datadog.ErrorTrackingSkipReasonLink?
        public var resolution: String?

        public init(meaning: String, link: Datadog.ErrorTrackingSkipReasonLink? = nil, resolution: String? = nil) {
            self.meaning = meaning
            self.link = link
            self.resolution = resolution
        }
    }
}
