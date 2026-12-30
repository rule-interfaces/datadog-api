public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceBaseArrayLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var `self`: String?

        public init(next: String? = nil, self _self: String? = nil) {
            self.next = next
            self.`self` = _self
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateResponsePayloadLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: String?

        public init(self _self: String? = nil) {
            self.`self` = _self
        }
    }
}
