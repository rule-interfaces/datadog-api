public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var globalTime: Datadog.SecureEmbedGlobalTime
        public var globalTimeSelectable: Bool
        public var selectableTemplateVars: [Datadog.SecureEmbedSelectableTemplateVariable]
        public var status: Datadog.SecureEmbedCreateRequestAttributes.Status
        public var title: String
        public var viewingPreferences: Datadog.SecureEmbedViewingPreferences

        public init(
            globalTime: Datadog.SecureEmbedGlobalTime,
            globalTimeSelectable: Bool,
            selectableTemplateVars: [Datadog.SecureEmbedSelectableTemplateVariable],
            status: Datadog.SecureEmbedCreateRequestAttributes.Status,
            title: String,
            viewingPreferences: Datadog.SecureEmbedViewingPreferences
        ) {
            self.globalTime = globalTime
            self.globalTimeSelectable = globalTimeSelectable
            self.selectableTemplateVars = selectableTemplateVars
            self.status = status
            self.title = title
            self.viewingPreferences = viewingPreferences
        }
    }
}

extension Datadog.SecureEmbedCreateRequestAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.SecureEmbedCreateRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
