public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageUrlSettingCreateAttributes
        public let type: Datadog.StatuspageUrlSettingCreateData.TypeValue

        public init(attributes: Datadog.StatuspageUrlSettingCreateAttributes) {
            self.attributes = attributes
            self.type = .statuspageUrlSetting
        }

        private init(attributes: Datadog.StatuspageUrlSettingCreateAttributes, type: Datadog.StatuspageUrlSettingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.StatuspageUrlSettingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageUrlSettingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageUrlSetting = "statuspage-url-setting"
    }
}
