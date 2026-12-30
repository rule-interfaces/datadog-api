public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberFormatUnitScale: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var unitName: String?

        public init(type: String? = nil, unitName: String? = nil) {
            self.type = type
            self.unitName = unitName
        }
    }
}
