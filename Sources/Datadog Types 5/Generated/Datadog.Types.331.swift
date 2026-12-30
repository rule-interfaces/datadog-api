public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberFormatUnitCanonical: Hashable, Sendable, JSON.Coded {
        public var perUnitName: String?
        public var type: String?
        public var unitName: String?

        public init(perUnitName: String? = nil, type: String? = nil, unitName: String? = nil) {
            self.perUnitName = perUnitName
            self.type = type
            self.unitName = unitName
        }
    }
}
