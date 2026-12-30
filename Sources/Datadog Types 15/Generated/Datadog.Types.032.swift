public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageUrlSettingUpdateAttributes
        public var id: String
        public let type: Datadog.StatuspageUrlSettingUpdateData.TypeValue

        public init(attributes: Datadog.StatuspageUrlSettingUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .statuspageUrlSetting
        }

        private init(attributes: Datadog.StatuspageUrlSettingUpdateAttributes, id: String, type: Datadog.StatuspageUrlSettingUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.StatuspageUrlSettingUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageUrlSettingUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageUrlSetting = "statuspage-url-setting"
    }
}
