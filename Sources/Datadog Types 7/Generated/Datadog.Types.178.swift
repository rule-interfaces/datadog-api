public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesRelationsItems: Hashable, Sendable, JSON.Coded {
        public var dependsOn: [String]?
        public var ref: String?

        public init(dependsOn: [String]? = nil, ref: String? = nil) {
            self.dependsOn = dependsOn
            self.ref = ref
        }
    }
}
