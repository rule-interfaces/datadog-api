public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudInventorySyncConfigAttributes
        public var id: String
        public let type: Datadog.CloudInventorySyncConfigResponseData.TypeValue

        public init(attributes: Datadog.CloudInventorySyncConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .syncConfigs
        }

        private init(attributes: Datadog.CloudInventorySyncConfigAttributes, id: String, type: Datadog.CloudInventorySyncConfigResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CloudInventorySyncConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudInventorySyncConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case syncConfigs = "sync_configs"
    }
}
