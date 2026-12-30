import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsChannelInfoResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MicrosoftTeamsChannelInfoResponseData.TypeValue.msTeamsChannelInfo)
        public let type: Datadog.MicrosoftTeamsChannelInfoResponseData.TypeValue
        public var attributes: Datadog.MicrosoftTeamsChannelInfoResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.MicrosoftTeamsChannelInfoResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .msTeamsChannelInfo
        }

        private init(type: Datadog.MicrosoftTeamsChannelInfoResponseData.TypeValue, attributes: Datadog.MicrosoftTeamsChannelInfoResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MicrosoftTeamsChannelInfoResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsChannelInfoResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case msTeamsChannelInfo = "ms-teams-channel-info"
    }
}
