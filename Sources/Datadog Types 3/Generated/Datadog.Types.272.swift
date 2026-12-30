public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigurationLayer: Hashable, Sendable, JSON.Coded {
        public var compiledConfiguration: String?
        public var envConfiguration: String?
        public var fileConfiguration: String?
        public var remoteConfiguration: String?
        public var runtimeConfiguration: String?

        public init(compiledConfiguration: String? = nil, envConfiguration: String? = nil, fileConfiguration: String? = nil, remoteConfiguration: String? = nil, runtimeConfiguration: String? = nil) {
            self.compiledConfiguration = compiledConfiguration
            self.envConfiguration = envConfiguration
            self.fileConfiguration = fileConfiguration
            self.remoteConfiguration = remoteConfiguration
            self.runtimeConfiguration = runtimeConfiguration
        }
    }
}
