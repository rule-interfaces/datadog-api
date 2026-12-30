public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelPhoneConfig: Hashable, Sendable, JSON.Coded {
        public var formattedNumber: String
        public var number: String
        public var region: String
        public let type: Datadog.NotificationChannelPhoneConfig.TypeValue
        public var verified: Bool
        public var availableNotificationTypes: [Datadog.NotificationChannelPhoneConfig.AvailableNotificationTypes]?
        public var smsSubscribedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            formattedNumber: String,
            number: String,
            region: String,
            verified: Bool,
            availableNotificationTypes: [Datadog.NotificationChannelPhoneConfig.AvailableNotificationTypes]? = nil,
            smsSubscribedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.formattedNumber = formattedNumber
            self.number = number
            self.region = region
            self.verified = verified
            self.availableNotificationTypes = availableNotificationTypes
            self.smsSubscribedAt = smsSubscribedAt
            self.type = .phone
        }

        private init(
            formattedNumber: String,
            number: String,
            region: String,
            type: Datadog.NotificationChannelPhoneConfig.TypeValue,
            verified: Bool,
            availableNotificationTypes: [Datadog.NotificationChannelPhoneConfig.AvailableNotificationTypes]?,
            smsSubscribedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.formattedNumber = formattedNumber
            self.number = number
            self.region = region
            self.type = type
            self.verified = verified
            self.availableNotificationTypes = availableNotificationTypes
            self.smsSubscribedAt = smsSubscribedAt
        }
    }
}

extension Datadog.NotificationChannelPhoneConfig.AvailableNotificationTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Datadog.NotificationChannelPhoneConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationChannelPhoneConfig {
    public enum AvailableNotificationTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case voice
        case other(String)
    }
}

extension Datadog.NotificationChannelPhoneConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
