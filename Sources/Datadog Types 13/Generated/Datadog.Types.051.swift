public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipSettingsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipSettingsAttributes
        public var id: String
        public let type: Datadog.OwnershipSettingsData.TypeValue

        public init(attributes: Datadog.OwnershipSettingsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipSettings
        }

        private init(attributes: Datadog.OwnershipSettingsAttributes, id: String, type: Datadog.OwnershipSettingsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipSettingsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipSettingsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipSettings = "ownership_settings"
    }
}
