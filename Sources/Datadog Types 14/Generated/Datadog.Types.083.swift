public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RerouteOnCallPageRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var target: Datadog.CreatePageRequestDataAttributesTarget
        public var comment: String?

        public init(target: Datadog.CreatePageRequestDataAttributesTarget, comment: String? = nil) {
            self.target = target
            self.comment = comment
        }
    }
}
