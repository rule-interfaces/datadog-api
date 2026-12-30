public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityDependencyLocations: Hashable, Sendable, JSON.Coded {
        public var block: Datadog.DependencyLocation
        public var name: Datadog.DependencyLocation?
        public var version: Datadog.DependencyLocation?

        public init(block: Datadog.DependencyLocation, name: Datadog.DependencyLocation? = nil, version: Datadog.DependencyLocation? = nil) {
            self.block = block
            self.name = name
            self.version = version
        }
    }
}
