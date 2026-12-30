import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsStepDetail: Hashable, Sendable, JSON.Coded {
        @Named("allowFailure")
        public var allowFailure: Bool?
        @Named("browserErrors")
        public var browserErrors: [Datadog.SyntheticsBrowserError]?
        @Named("checkType")
        public var checkType: Datadog.SyntheticsStepDetail.CheckType?
        public var description: String?
        public var duration: Double?
        public var error: String?
        public var failure: Datadog.SyntheticsBrowserTestResultFailure?
        @Named("playingTab")
        public var playingTab: Int64?
        @Named("screenshotBucketKey")
        public var screenshotBucketKey: Bool?
        public var skipped: Bool?
        @Named("snapshotBucketKey")
        public var snapshotBucketKey: Bool?
        @Named("stepId")
        public var stepId: Int64?
        @Named("subTestStepDetails")
        public var subTestStepDetails: [Datadog.SyntheticsStepDetail]?
        @Named("timeToInteractive")
        public var timeToInteractive: Double?
        public var type: Datadog.SyntheticsStepDetail.TypeValue?
        public var url: String?
        public var value: JSON?
        @Named("vitalsMetrics")
        public var vitalsMetrics: [Datadog.SyntheticsCoreWebVitals]?
        public var warnings: [Datadog.SyntheticsStepDetailWarning]?

        public init(
            allowFailure: Bool? = nil,
            browserErrors: [Datadog.SyntheticsBrowserError]? = nil,
            checkType: Datadog.SyntheticsStepDetail.CheckType? = nil,
            description: String? = nil,
            duration: Double? = nil,
            error: String? = nil,
            failure: Datadog.SyntheticsBrowserTestResultFailure? = nil,
            playingTab: Int64? = nil,
            screenshotBucketKey: Bool? = nil,
            skipped: Bool? = nil,
            snapshotBucketKey: Bool? = nil,
            stepId: Int64? = nil,
            subTestStepDetails: [Datadog.SyntheticsStepDetail]? = nil,
            timeToInteractive: Double? = nil,
            type: Datadog.SyntheticsStepDetail.TypeValue? = nil,
            url: String? = nil,
            value: JSON? = nil,
            vitalsMetrics: [Datadog.SyntheticsCoreWebVitals]? = nil,
            warnings: [Datadog.SyntheticsStepDetailWarning]? = nil
        ) {
            self.allowFailure = allowFailure
            self.browserErrors = browserErrors
            self.checkType = checkType
            self.description = description
            self.duration = duration
            self.error = error
            self.failure = failure
            self.playingTab = playingTab
            self.screenshotBucketKey = screenshotBucketKey
            self.skipped = skipped
            self.snapshotBucketKey = snapshotBucketKey
            self.stepId = stepId
            self.subTestStepDetails = subTestStepDetails
            self.timeToInteractive = timeToInteractive
            self.type = type
            self.url = url
            self.value = value
            self.vitalsMetrics = vitalsMetrics
            self.warnings = warnings
        }
    }
}

extension Datadog.SyntheticsStepDetail.CheckType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "equals": .equals
            case "notEquals": .notEquals
            case "contains": .contains
            case "notContains": .notContains
            case "startsWith": .startsWith
            case "notStartsWith": .notStartsWith
            case "greater": .greater
            case "lower": .lower
            case "greaterEquals": .greaterEquals
            case "lowerEquals": .lowerEquals
            case "matchRegex": .matchRegex
            case "between": .between
            case "isEmpty": .isEmpty
            case "notIsEmpty": .notIsEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "equals"
        case .notEquals: "notEquals"
        case .contains: "contains"
        case .notContains: "notContains"
        case .startsWith: "startsWith"
        case .notStartsWith: "notStartsWith"
        case .greater: "greater"
        case .lower: "lower"
        case .greaterEquals: "greaterEquals"
        case .lowerEquals: "lowerEquals"
        case .matchRegex: "matchRegex"
        case .between: "between"
        case .isEmpty: "isEmpty"
        case .notIsEmpty: "notIsEmpty"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsStepDetail.TypeValue {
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

extension Datadog.SyntheticsStepDetail {
    public enum CheckType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case contains
        case notContains
        case startsWith
        case notStartsWith
        case greater
        case lower
        case greaterEquals
        case lowerEquals
        case matchRegex
        case between
        case isEmpty
        case notIsEmpty
        case other(String)
    }
}

extension Datadog.SyntheticsStepDetail {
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
