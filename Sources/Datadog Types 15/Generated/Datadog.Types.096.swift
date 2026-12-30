public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageUrlSettingResponseAttributes
        public var id: String
        public let type: Datadog.StatuspageUrlSettingResponseData.TypeValue

        public init(attributes: Datadog.StatuspageUrlSettingResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .statuspageUrlSetting
        }

        private init(attributes: Datadog.StatuspageUrlSettingResponseAttributes, id: String, type: Datadog.StatuspageUrlSettingResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.StatuspageUrlSettingResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageUrlSettingResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageUrlSetting = "statuspage-url-setting"
    }
}
