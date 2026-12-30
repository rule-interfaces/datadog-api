public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelEmailConfig: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var formats: [Datadog.NotificationChannelEmailConfig.Formats]
        public let type: Datadog.NotificationChannelEmailConfig.TypeValue
        public var verified: Bool?

        public init(address: String, formats: [Datadog.NotificationChannelEmailConfig.Formats], verified: Bool? = nil) {
            self.address = address
            self.formats = formats
            self.verified = verified
            self.type = .email
        }

        private init(address: String, formats: [Datadog.NotificationChannelEmailConfig.Formats], type: Datadog.NotificationChannelEmailConfig.TypeValue, verified: Bool?) {
            self.address = address
            self.formats = formats
            self.type = type
            self.verified = verified
        }
    }
}

extension Datadog.NotificationChannelEmailConfig.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Datadog.NotificationChannelEmailConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.NotificationChannelEmailConfig {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case other(String)
    }
}

extension Datadog.NotificationChannelEmailConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
