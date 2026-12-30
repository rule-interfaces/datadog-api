public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KindData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.KindAttributes?
        public var id: String?
        public var meta: Datadog.KindMetadata?
        public var type: String?

        public init(attributes: Datadog.KindAttributes? = nil, id: String? = nil, meta: Datadog.KindMetadata? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = type
        }
    }
}
