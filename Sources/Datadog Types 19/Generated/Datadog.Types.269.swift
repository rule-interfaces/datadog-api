public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageAsIncludedAttributes: Hashable, Sendable, JSON.Coded {
        public var companyLogo: String?
        public var components: [Datadog.StatusPageAsIncludedAttributesComponentsItems]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customDomain: String?
        public var customDomainEnabled: Bool?
        public var domainPrefix: String?
        public var emailHeaderImage: String?
        public var emailNotificationsEnabled: Bool?
        public var enabled: Bool?
        public var favicon: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var msTeamsSubscriptionsEnabled: Bool?
        public var name: String?
        public var pageUrl: String?
        public var rssFeedEnabled: Bool?
        public var slackAppIcon: String?
        public var slackSubscriptionsEnabled: Bool?
        public var subscriptionsEnabled: Bool?
        public var type: Datadog.StatusPageAsIncludedAttributes.TypeValue?
        public var visualizationLayout: Datadog.StatusPageAsIncludedAttributes.VisualizationLayout?
        public var visualizationType: Datadog.StatusPageAsIncludedAttributes.VisualizationType?

        public init(
            companyLogo: String? = nil,
            components: [Datadog.StatusPageAsIncludedAttributesComponentsItems]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customDomain: String? = nil,
            customDomainEnabled: Bool? = nil,
            domainPrefix: String? = nil,
            emailHeaderImage: String? = nil,
            emailNotificationsEnabled: Bool? = nil,
            enabled: Bool? = nil,
            favicon: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            msTeamsSubscriptionsEnabled: Bool? = nil,
            name: String? = nil,
            pageUrl: String? = nil,
            rssFeedEnabled: Bool? = nil,
            slackAppIcon: String? = nil,
            slackSubscriptionsEnabled: Bool? = nil,
            subscriptionsEnabled: Bool? = nil,
            type: Datadog.StatusPageAsIncludedAttributes.TypeValue? = nil,
            visualizationLayout: Datadog.StatusPageAsIncludedAttributes.VisualizationLayout? = nil,
            visualizationType: Datadog.StatusPageAsIncludedAttributes.VisualizationType? = nil
        ) {
            self.companyLogo = companyLogo
            self.components = components
            self.createdAt = createdAt
            self.customDomain = customDomain
            self.customDomainEnabled = customDomainEnabled
            self.domainPrefix = domainPrefix
            self.emailHeaderImage = emailHeaderImage
            self.emailNotificationsEnabled = emailNotificationsEnabled
            self.enabled = enabled
            self.favicon = favicon
            self.modifiedAt = modifiedAt
            self.msTeamsSubscriptionsEnabled = msTeamsSubscriptionsEnabled
            self.name = name
            self.pageUrl = pageUrl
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

extension Datadog.StatusPageAsIncludedAttributes.TypeValue {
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

extension Datadog.StatusPageAsIncludedAttributes.VisualizationLayout {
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

extension Datadog.StatusPageAsIncludedAttributes.VisualizationType {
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

extension Datadog.StatusPageAsIncludedAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case `private`
        case other(String)
    }
}

extension Datadog.StatusPageAsIncludedAttributes {
    public enum VisualizationLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case list
        case grid
        case other(String)
    }
}

extension Datadog.StatusPageAsIncludedAttributes {
    public enum VisualizationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case barsAndUptimePercentage
        case barsOnly
        case componentNameOnly
        case other(String)
    }
}
