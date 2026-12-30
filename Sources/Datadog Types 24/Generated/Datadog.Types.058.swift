public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentRespondersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentResponderDataResponse]
        public var included: [Datadog.IncidentResponderIncludedItem]?
        public var links: [String: String]?
        public var meta: Datadog.IncidentRespondersResponseMeta?

        public init(
            data: [Datadog.IncidentResponderDataResponse],
            included: [Datadog.IncidentResponderIncludedItem]? = nil,
            links: [String: String]? = nil,
            meta: Datadog.IncidentRespondersResponseMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
