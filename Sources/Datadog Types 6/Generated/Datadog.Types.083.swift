public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchStatusPageRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var companyLogo: String?
        public var domainPrefix: String?
        public var emailHeaderImage: String?
        public var emailNotificationsEnabled: Bool?
        public var favicon: String?
        public var msTeamsSubscriptionsEnabled: Bool?
        public var name: String?
        public var rssFeedEnabled: Bool?
        public var slackAppIcon: String?
        public var slackSubscriptionsEnabled: Bool?
        public var subscriptionsEnabled: Bool?
        public var type: Datadog.PatchStatusPageRequestDataAttributes.TypeValue?
        public var visualizationLayout: Datadog.PatchStatusPageRequestDataAttributes.VisualizationLayout?
        public var visualizationType: Datadog.PatchStatusPageRequestDataAttributes.VisualizationType?

        public init(
            companyLogo: String? = nil,
            domainPrefix: String? = nil,
            emailHeaderImage: String? = nil,
            emailNotificationsEnabled: Bool? = nil,
            favicon: String? = nil,
            msTeamsSubscriptionsEnabled: Bool? = nil,
            name: String? = nil,
            rssFeedEnabled: Bool? = nil,
            slackAppIcon: String? = nil,
            slackSubscriptionsEnabled: Bool? = nil,
            subscriptionsEnabled: Bool? = nil,
            type: Datadog.PatchStatusPageRequestDataAttributes.TypeValue? = nil,
            visualizationLayout: Datadog.PatchStatusPageRequestDataAttributes.VisualizationLayout? = nil,
            visualizationType: Datadog.PatchStatusPageRequestDataAttributes.VisualizationType? = nil
        ) {
            self.companyLogo = companyLogo
            self.domainPrefix = domainPrefix
            self.emailHeaderImage = emailHeaderImage
            self.emailNotificationsEnabled = emailNotificationsEnabled
            self.favicon = favicon
            self.msTeamsSubscriptionsEnabled = msTeamsSubscriptionsEnabled
            self.name = name
            self.rssFeedEnabled = rssFeedEnabled
            self.slackAppIcon = slackAppIcon
            self.slackSubscriptionsEnabled = slackSubscriptionsEnabled
            self.subscriptionsEnabled = subscriptionsEnabled
            self.type = type
            self.visualizationLayout = visualizationLayout
            self.visualizationType = visualizationType
        }
    }
}

extension Datadog.PatchStatusPageRequestDataAttributes.TypeValue {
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

extension Datadog.PatchStatusPageRequestDataAttributes.VisualizationLayout {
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

extension Datadog.PatchStatusPageRequestDataAttributes.VisualizationType {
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

extension Datadog.PatchStatusPageRequestDataAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case `private`
        case other(String)
    }
}

extension Datadog.PatchStatusPageRequestDataAttributes {
    public enum VisualizationLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case grid
        case other(String)
    }
}

extension Datadog.PatchStatusPageRequestDataAttributes {
    public enum VisualizationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case barsAndUptimePercentage
        case barsOnly
        case componentNameOnly
        case other(String)
    }
}
