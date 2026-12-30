public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipSettingsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipSettingsRequestAttributes
        public let type: Datadog.OwnershipSettingsRequestData.TypeValue

        public init(attributes: Datadog.OwnershipSettingsRequestAttributes) {
            self.attributes = attributes
            self.type = .ownershipSettings
        }

        private init(attributes: Datadog.OwnershipSettingsRequestAttributes, type: Datadog.OwnershipSettingsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OwnershipSettingsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipSettingsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipSettings = "ownership_settings"
    }
}
