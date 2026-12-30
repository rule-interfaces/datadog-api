public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityServicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ApplicationSecurityServiceResource]
        public var meta: Datadog.ApplicationSecurityServicesMetadata

        public init(data: [Datadog.ApplicationSecurityServiceResource], meta: Datadog.ApplicationSecurityServicesMetadata) {
            self.data = data
            self.meta = meta
        }
    }
}
