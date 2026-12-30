import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsStep: Hashable, Sendable, JSON.Coded {
        @Named("allowFailure")
        public var allowFailure: Bool?
        @Named("alwaysExecute")
        public var alwaysExecute: Bool?
        @Named("exitIfSucceed")
        public var exitIfSucceed: Bool?
        @Named("isCritical")
        public var isCritical: Bool?
        public var name: String?
        @Named("noScreenshot")
        public var noScreenshot: Bool?
        public var params: JSON?
        public var publicId: String?
        public var timeout: Int64?
        public var type: Datadog.SyntheticsStep.TypeValue?

        public init(
            allowFailure: Bool? = nil,
            alwaysExecute: Bool? = nil,
            exitIfSucceed: Bool? = nil,
            isCritical: Bool? = nil,
            name: String? = nil,
            noScreenshot: Bool? = nil,
            params: JSON? = nil,
            publicId: String? = nil,
            timeout: Int64? = nil,
            type: Datadog.SyntheticsStep.TypeValue? = nil
        ) {
            self.allowFailure = allowFailure
            self.alwaysExecute = alwaysExecute
            self.exitIfSucceed = exitIfSucceed
            self.isCritical = isCritical
            self.name = name
            self.noScreenshot = noScreenshot
            self.params = params
            self.publicId = publicId
            self.timeout = timeout
            self.type = type
        }
    }
}

extension Datadog.SyntheticsStep.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "assertCurrentUrl": .assertCurrentUrl
            case "assertElementAttribute": .assertElementAttribute
            case "assertElementContent": .assertElementContent
            case "assertElementPresent": .assertElementPresent
            case "assertEmail": .assertEmail
            case "assertFileDownload": .assertFileDownload
            case "assertFromJavascript": .assertFromJavascript
            case "assertPageContains": .assertPageContains
            case "assertPageLacks": .assertPageLacks
            case "assertRequests": .assertRequests
            case "assertVideoPlaying": .assertVideoPlaying
            case "click": .click
            case "drag": .drag
            case "drop": .drop
            case "extractFromJavascript": .extractFromJavascript
            case "extractFromEmailBody": .extractFromEmailBody
            case "extractVariable": .extractVariable
            case "goToEmailLink": .goToEmailLink
            case "goToUrl": .goToUrl
            case "goToUrlAndMeasureTti": .goToUrlAndMeasureTti
            case "hover": .hover
            case "playSubTest": .playSubTest
            case "pressKey": .pressKey
            case "refresh": .refresh
            case "runApiTest": .runApiTest
            case "scroll": .scroll
            case "selectOption": .selectOption
            case "typeText": .typeText
            case "uploadFiles": .uploadFiles
            case "wait": .wait
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assertCurrentUrl: "assertCurrentUrl"
        case .assertElementAttribute: "assertElementAttribute"
        case .assertElementContent: "assertElementContent"
        case .assertElementPresent: "assertElementPresent"
        case .assertEmail: "assertEmail"
        case .assertFileDownload: "assertFileDownload"
        case .assertFromJavascript: "assertFromJavascript"
        case .assertPageContains: "assertPageContains"
        case .assertPageLacks: "assertPageLacks"
        case .assertRequests: "assertRequests"
        case .assertVideoPlaying: "assertVideoPlaying"
        case .click: "click"
        case .drag: "drag"
        case .drop: "drop"
        case .extractFromJavascript: "extractFromJavascript"
        case .extractFromEmailBody: "extractFromEmailBody"
        case .extractVariable: "extractVariable"
        case .goToEmailLink: "goToEmailLink"
        case .goToUrl: "goToUrl"
        case .goToUrlAndMeasureTti: "goToUrlAndMeasureTti"
        case .hover: "hover"
        case .playSubTest: "playSubTest"
        case .pressKey: "pressKey"
        case .refresh: "refresh"
        case .runApiTest: "runApiTest"
        case .scroll: "scroll"
        case .selectOption: "selectOption"
        case .typeText: "typeText"
        case .uploadFiles: "uploadFiles"
        case .wait: "wait"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsStep {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assertCurrentUrl
        case assertElementAttribute
        case assertElementContent
        case assertElementPresent
        case assertEmail
        case assertFileDownload
        case assertFromJavascript
        case assertPageContains
        case assertPageLacks
        case assertRequests
        case assertVideoPlaying
        case click
        case drag
        case drop
        case extractFromJavascript
        case extractFromEmailBody
        case extractVariable
        case goToEmailLink
        case goToUrl
        case goToUrlAndMeasureTti
        case hover
        case playSubTest
        case pressKey
        case refresh
        case runApiTest
        case scroll
        case selectOption
        case typeText
        case uploadFiles
        case wait
        case other(String)
    }
}
