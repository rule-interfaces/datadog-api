public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceListDataAttributes: Hashable, Sendable, JSON.Coded {
        public var metadata: [Datadog.ServiceListDataAttributesMetadataItems]?
        public var services: [String]?

        public init(metadata: [Datadog.ServiceListDataAttributesMetadataItems]? = nil, services: [String]? = nil) {
            self.metadata = metadata
            self.services = services
        }
    }
}
