public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponseAttributesAttributes: Hashable, Sendable, JSON.Coded {
        public var evt: Datadog.EventCreateResponseAttributesAttributesEvt?

        public init(evt: Datadog.EventCreateResponseAttributesAttributesEvt? = nil) {
            self.evt = evt
        }
    }
}
