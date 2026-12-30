import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStepParamsElement: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("contextType")
        public var contextType: Datadog.SyntheticsMobileStepParamsElement.ContextType?
        @Named("elementDescription")
        public var elementDescription: String?
        @Named("multiLocator")
        public var multiLocator: JSON?
        @Named("relativePosition")
        public var relativePosition: Datadog.SyntheticsMobileStepParamsElementRelativePosition?
        @Named("textContent")
        public var textContent: String?
        @Named("userLocator")
        public var userLocator: Datadog.SyntheticsMobileStepParamsElementUserLocator?
        @Named("viewName")
        public var viewName: String?

        public init(
            context: String? = nil,
            contextType: Datadog.SyntheticsMobileStepParamsElement.ContextType? = nil,
            elementDescription: String? = nil,
            multiLocator: JSON? = nil,
            relativePosition: Datadog.SyntheticsMobileStepParamsElementRelativePosition? = nil,
            textContent: String? = nil,
            userLocator: Datadog.SyntheticsMobileStepParamsElementUserLocator? = nil,
            viewName: String? = nil
        ) {
            self.context = context
            self.contextType = contextType
            self.elementDescription = elementDescription
            self.multiLocator = multiLocator
            self.relativePosition = relativePosition
            self.textContent = textContent
            self.userLocator = userLocator
            self.viewName = viewName
        }
    }
}

extension Datadog.SyntheticsMobileStepParamsElement.ContextType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .web: "web"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileStepParamsElement {
    public enum ContextType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case web
        case other(String)
    }
}
