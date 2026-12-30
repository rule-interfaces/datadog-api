public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMGeoIPProcessingAttributes: Hashable, Sendable, JSON.Coded {
        public var removeGeo: Bool
        public var removeIp: Bool

        public init(removeGeo: Bool, removeIp: Bool) {
            self.removeGeo = removeGeo
            self.removeIp = removeIp
        }
    }
}
