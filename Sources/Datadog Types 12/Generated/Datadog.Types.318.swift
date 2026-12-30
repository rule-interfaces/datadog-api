import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTrigger: Hashable, Sendable, JSON.Coded {
        @Named("rateLimit")
        public var rateLimit: Datadog.TriggerRateLimit?
        public var version: String?

        public init(rateLimit: Datadog.TriggerRateLimit? = nil, version: String? = nil) {
            self.rateLimit = rateLimit
            self.version = version
        }
    }
}
