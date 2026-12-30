public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesTagsTool: Hashable, Sendable, JSON.Coded {
        public var generator: Datadog.ScaRequestDataAttributesTagsToolGenerator?

        public init(generator: Datadog.ScaRequestDataAttributesTagsToolGenerator? = nil) {
            self.generator = generator
        }
    }
}
