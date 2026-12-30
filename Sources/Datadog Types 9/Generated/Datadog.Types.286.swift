public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionQueryMockedOutputsObject: Hashable, Sendable, JSON.Coded {
        public var enabled: Datadog.ActionQueryMockedOutputsEnabled
        public var outputs: String?

        public init(enabled: Datadog.ActionQueryMockedOutputsEnabled, outputs: String? = nil) {
            self.enabled = enabled
            self.outputs = outputs
        }
    }
}
