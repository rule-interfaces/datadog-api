public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3DatadogPipelines: Hashable, Sendable, JSON.Coded {
        public var fingerprints: [String]?

        public init(fingerprints: [String]? = nil) {
            self.fingerprints = fingerprints
        }
    }
}
