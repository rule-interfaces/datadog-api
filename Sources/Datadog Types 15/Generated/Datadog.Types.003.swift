import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppProtectionLevelRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateAppProtectionLevelRequestData.TypeValue.protectionLevel)
        public let type: Datadog.UpdateAppProtectionLevelRequestData.TypeValue
        public var attributes: Datadog.UpdateAppProtectionLevelRequestDataAttributes?

        public init(attributes: Datadog.UpdateAppProtectionLevelRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .protectionLevel
        }

        private init(type: Datadog.UpdateAppProtectionLevelRequestData.TypeValue, attributes: Datadog.UpdateAppProtectionLevelRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateAppProtectionLevelRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppProtectionLevelRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectionLevel
    }
}
