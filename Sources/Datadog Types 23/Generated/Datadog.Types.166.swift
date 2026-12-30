import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileStep: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var params: Datadog.SyntheticsMobileStepParams
        public var type: Datadog.SyntheticsMobileStep.TypeValue
        @Named("allowFailure")
        public var allowFailure: Bool?
        @Named("hasNewStepElement")
        public var hasNewStepElement: Bool?
        @Named("isCritical")
        public var isCritical: Bool?
        @Named("noScreenshot")
        public var noScreenshot: Bool?
        @Named("publicId")
        public var publicId: String?
        public var timeout: Int64?

        public init(
            name: String,
            params: Datadog.SyntheticsMobileStepParams,
            type: Datadog.SyntheticsMobileStep.TypeValue,
            allowFailure: Bool? = nil,
            hasNewStepElement: Bool? = nil,
            isCritical: Bool? = nil,
            noScreenshot: Bool? = nil,
            publicId: String? = nil,
            timeout: Int64? = nil
        ) {
            self.name = name
            self.params = params
            self.type = type
            self.allowFailure = allowFailure
            self.hasNewStepElement = hasNewStepElement
            self.isCritical = isCritical
            self.noScreenshot = noScreenshot
            self.publicId = publicId
            self.timeout = timeout
        }
    }
}

extension Datadog.SyntheticsMobileStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assertElementContent": .assertElementContent
            case "assertScreenContains": .assertScreenContains
            case "assertScreenLacks": .assertScreenLacks
            case "doubleTap": .doubleTap
            case "extractVariable": .extractVariable
            case "flick": .flick
            case "openDeeplink": .openDeeplink
            case "playSubTest": .playSubTest
            case "pressBack": .pressBack
            case "restartApplication": .restartApplication
            case "rotate": .rotate
            case "scroll": .scroll
            case "scrollToElement": .scrollToElement
            case "tap": .tap
            case "toggleWiFi": .toggleWiFi
            case "typeText": .typeText
            case "wait": .wait
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assertElementContent: "assertElementContent"
        case .assertScreenContains: "assertScreenContains"
        case .assertScreenLacks: "assertScreenLacks"
        case .doubleTap: "doubleTap"
        case .extractVariable: "extractVariable"
        case .flick: "flick"
        case .openDeeplink: "openDeeplink"
        case .playSubTest: "playSubTest"
        case .pressBack: "pressBack"
        case .restartApplication: "restartApplication"
        case .rotate: "rotate"
        case .scroll: "scroll"
        case .scrollToElement: "scrollToElement"
        case .tap: "tap"
        case .toggleWiFi: "toggleWiFi"
        case .typeText: "typeText"
        case .wait: "wait"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assertElementContent
        case assertScreenContains
        case assertScreenLacks
        case doubleTap
        case extractVariable
        case flick
        case openDeeplink
        case playSubTest
        case pressBack
        case restartApplication
        case rotate
        case scroll
        case scrollToElement
        case tap
        case toggleWiFi
        case typeText
        case wait
        case other(String)
    }
}
