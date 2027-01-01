public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var enforcedApplicationTags: Bool

        public init(enforcedApplicationTags: Bool) {
            self.enforcedApplicationTags = enforcedApplicationTags
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var enforcedApplicationTags: Bool

        public init(enforcedApplicationTags: Bool) {
            self.enforcedApplicationTags = enforcedApplicationTags
        }
    }
}
