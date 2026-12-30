public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentAttributeUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: [Datadog.TimelineCellContentAttributeChange]

        public init(attributes: [Datadog.TimelineCellContentAttributeChange]) {
            self.attributes = attributes
        }
    }
}
