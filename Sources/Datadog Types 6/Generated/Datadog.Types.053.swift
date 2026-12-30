public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMGeoIPProcessingUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var removeGeo: Bool?
        public var removeIp: Bool?

        public init(removeGeo: Bool? = nil, removeIp: Bool? = nil) {
            self.removeGeo = removeGeo
            self.removeIp = removeIp
        }
    }
}
