public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMappingCustomMetadata: Hashable, Sendable, JSON.Coded {
        public var `class`: String
        public var version: String
        public var profiles: [String]?

        public init(class: String, version: String, profiles: [String]? = nil) {
            self.`class` = `class`
            self.version = version
            self.profiles = profiles
        }
    }
}
