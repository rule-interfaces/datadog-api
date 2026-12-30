public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmailNotificationChannelConfig: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var formats: [Datadog.CreateEmailNotificationChannelConfig.Formats]
        public let type: Datadog.CreateEmailNotificationChannelConfig.TypeValue

        public init(address: String, formats: [Datadog.CreateEmailNotificationChannelConfig.Formats]) {
            self.address = address
            self.formats = formats
            self.type = .email
        }

        private init(address: String, formats: [Datadog.CreateEmailNotificationChannelConfig.Formats], type: Datadog.CreateEmailNotificationChannelConfig.TypeValue) {
            self.address = address
            self.formats = formats
            self.type = type
        }
    }
}

extension Datadog.CreateEmailNotificationChannelConfig.Formats {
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

extension Datadog.CreateEmailNotificationChannelConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateEmailNotificationChannelConfig {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case other(String)
    }
}

extension Datadog.CreateEmailNotificationChannelConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
