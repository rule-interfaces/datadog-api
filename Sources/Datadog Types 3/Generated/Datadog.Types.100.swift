public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentConfigureV2Package: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var version: String
        public var apmInstrumentation: String?

        public init(name: String, version: String, apmInstrumentation: String? = nil) {
            self.name = name
            self.version = version
            self.apmInstrumentation = apmInstrumentation
        }
    }
}
