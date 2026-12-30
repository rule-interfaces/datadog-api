public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStatusPageRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var domainPrefix: String
        public var name: String
        public var type: Datadog.CreateStatusPageRequestDataAttributes.TypeValue
        public var visualizationType: Datadog.CreateStatusPageRequestDataAttributes.VisualizationType
        public var companyLogo: String?
        public var components: [Datadog.CreateStatusPageRequestDataAttributesComponentsItems]?
        public var emailHeaderImage: String?
        public var emailNotificationsEnabled: Bool?
        public var favicon: String?
        public var msTeamsSubscriptionsEnabled: Bool?
        public var rssFeedEnabled: Bool?
        public var slackAppIcon: String?
        public var slackSubscriptionsEnabled: Bool?
        public var subscriptionsEnabled: Bool?
        public var visualizationLayout: Datadog.CreateStatusPageRequestDataAttributes.VisualizationLayout?

        public init(
            domainPrefix: String,
            name: String,
            type: Datadog.CreateStatusPageRequestDataAttributes.TypeValue,
            visualizationType: Datadog.CreateStatusPageRequestDataAttributes.VisualizationType,
            companyLogo: String? = nil,
            components: [Datadog.CreateStatusPageRequestDataAttributesComponentsItems]? = nil,
            emailHeaderImage: String? = nil,
            emailNotificationsEnabled: Bool? = nil,
            favicon: String? = nil,
            msTeamsSubscriptionsEnabled: Bool? = nil,
            rssFeedEnabled: Bool? = nil,
            slackAppIcon: String? = nil,
            slackSubscriptionsEnabled: Bool? = nil,
            subscriptionsEnabled: Bool? = nil,
            visualizationLayout: Datadog.CreateStatusPageRequestDataAttributes.VisualizationLayout? = nil
        ) {
            self.domainPrefix = domainPrefix
            self.name = name
            self.type = type
            self.visualizationType = visualizationType
            self.companyLogo = companyLogo
            self.components = components
            self.emailHeaderImage = emailHeaderImage
            self.emailNotificationsEnabled = emailNotificationsEnabled
            self.favicon = favicon
            self.msTeamsSubscriptionsEnabled = msTeamsSubscriptionsEnabled
            self.rssFeedEnabled = rssFeedEnabled
            self.slackAppIcon = slackAppIcon
            self.slackSubscriptionsEnabled = slackSubscriptionsEnabled
            self.subscriptionsEnabled = subscriptionsEnabled
            self.visualizationLayout = visualizationLayout
        }
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "internal": .`internal`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`internal`: "internal"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes.VisualizationLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "list": .list
            case "grid": .grid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .list: "list"
        case .grid: "grid"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes.VisualizationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bars_and_uptime_percentage": .barsAndUptimePercentage
            case "bars_only": .barsOnly
            case "component_name_only": .componentNameOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .barsAndUptimePercentage: "bars_and_uptime_percentage"
        case .barsOnly: "bars_only"
        case .componentNameOnly: "component_name_only"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case `private`
        case other(String)
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes {
    public enum VisualizationLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case grid
        case other(String)
    }
}

extension Datadog.CreateStatusPageRequestDataAttributes {
    public enum VisualizationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case barsAndUptimePercentage
        case barsOnly
        case componentNameOnly
        case other(String)
    }
}
