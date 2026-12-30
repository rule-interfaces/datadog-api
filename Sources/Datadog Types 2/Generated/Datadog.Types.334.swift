public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponseAttributesAttributesEvt: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var uid: String?

        public init(id: String? = nil, uid: String? = nil) {
            self.id = id
            self.uid = uid
        }
    }
}
