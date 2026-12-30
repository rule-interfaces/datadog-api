public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponsePayload: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventCreateResponse?
        public var links: Datadog.EventCreateResponsePayloadLinks?

        public init(data: Datadog.EventCreateResponse? = nil, links: Datadog.EventCreateResponsePayloadLinks? = nil) {
            self.data = data
            self.links = links
        }
    }
}
