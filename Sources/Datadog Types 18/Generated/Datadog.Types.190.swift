public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var powerpackId: String
        public let type: Datadog.PowerpackWidgetDefinition.TypeValue
        public var backgroundColor: String?
        public var bannerImg: String?
        public var showTitle: Bool?
        public var templateVariables: Datadog.PowerpackTemplateVariables?
        public var title: String?

        public init(
            powerpackId: String,
            backgroundColor: String? = nil,
            bannerImg: String? = nil,
            showTitle: Bool? = nil,
            templateVariables: Datadog.PowerpackTemplateVariables? = nil,
            title: String? = nil
        ) {
            self.powerpackId = powerpackId
            self.backgroundColor = backgroundColor
            self.bannerImg = bannerImg
            self.showTitle = showTitle
            self.templateVariables = templateVariables
            self.title = title
            self.type = .powerpack
        }

        private init(
            powerpackId: String,
            type: Datadog.PowerpackWidgetDefinition.TypeValue,
            backgroundColor: String?,
            bannerImg: String?,
            showTitle: Bool?,
            templateVariables: Datadog.PowerpackTemplateVariables?,
            title: String?
        ) {
            self.powerpackId = powerpackId
            self.type = type
            self.backgroundColor = backgroundColor
            self.bannerImg = bannerImg
            self.showTitle = showTitle
            self.templateVariables = templateVariables
            self.title = title
        }
    }
}

extension Datadog.PowerpackWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PowerpackWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case powerpack
    }
}
