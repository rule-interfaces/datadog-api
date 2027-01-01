public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unit: Hashable, Sendable, JSON.Coded {
        public var family: String?
        public var name: String?
        public var plural: String?
        public var scaleFactor: Double?
        public var shortName: String?

        public init(family: String? = nil, name: String? = nil, plural: String? = nil, scaleFactor: Double? = nil, shortName: String? = nil) {
            self.family = family
            self.name = name
            self.plural = plural
            self.scaleFactor = scaleFactor
            self.shortName = shortName
        }
    }
}
