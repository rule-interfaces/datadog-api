public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetOtelCollectorConfigurationV2: Hashable, Sendable, JSON.Coded {
        public var collectorId: String?
        public var compiledConfiguration: String?
        public var distribution: String?

        public init(collectorId: String? = nil, compiledConfiguration: String? = nil, distribution: String? = nil) {
            self.collectorId = collectorId
            self.compiledConfiguration = compiledConfiguration
            self.distribution = distribution
        }
    }
}
