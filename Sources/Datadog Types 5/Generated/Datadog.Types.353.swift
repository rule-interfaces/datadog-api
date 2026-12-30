public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMappingCustomLookupTableEntry: Hashable, Sendable, JSON.Coded {
        public var contains: String?
        public var equals: JSON?
        public var equalsSource: String?
        public var matches: String?
        public var notMatches: String?
        public var value: JSON?

        public init(contains: String? = nil, equals: JSON? = nil, equalsSource: String? = nil, matches: String? = nil, notMatches: String? = nil, value: JSON? = nil) {
            self.contains = contains
            self.equals = equals
            self.equalsSource = equalsSource
            self.matches = matches
            self.notMatches = notMatches
            self.value = value
        }
    }
}
