public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestResultFailure: Hashable, Sendable, JSON.Coded {
        public var code: Datadog.SyntheticsBrowserTestResultFailure.Code?
        public var message: String?

        public init(code: Datadog.SyntheticsBrowserTestResultFailure.Code? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Datadog.SyntheticsBrowserTestResultFailure.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_REQUEST_FAILURE": .apiRequestFailure
            case "ASSERTION_FAILURE": .assertionFailure
            case "DOWNLOAD_FILE_TOO_LARGE": .downloadFileTooLarge
            case "ELEMENT_NOT_INTERACTABLE": .elementNotInteractable
            case "EMAIL_VARIABLE_NOT_DEFINED": .emailVariableNotDefined
            case "EVALUATE_JAVASCRIPT": .evaluateJavascript
            case "EVALUATE_JAVASCRIPT_CONTEXT": .evaluateJavascriptContext
            case "EXTRACT_VARIABLE": .extractVariable
            case "FORBIDDEN_URL": .forbiddenUrl
            case "FRAME_DETACHED": .frameDetached
            case "INCONSISTENCIES": .inconsistencies
            case "INTERNAL_ERROR": .internalError
            case "INVALID_TYPE_TEXT_DELAY": .invalidTypeTextDelay
            case "INVALID_URL": .invalidUrl
            case "INVALID_VARIABLE_PATTERN": .invalidVariablePattern
            case "INVISIBLE_ELEMENT": .invisibleElement
            case "LOCATE_ELEMENT": .locateElement
            case "NAVIGATE_TO_LINK": .navigateToLink
            case "OPEN_URL": .openUrl
            case "PRESS_KEY": .pressKey
            case "SERVER_CERTIFICATE": .serverCertificate
            case "SELECT_OPTION": .selectOption
            case "STEP_TIMEOUT": .stepTimeout
            case "SUB_TEST_NOT_PASSED": .subTestNotPassed
            case "TEST_TIMEOUT": .testTimeout
            case "TOO_MANY_HTTP_REQUESTS": .tooManyHttpRequests
            case "UNAVAILABLE_BROWSER": .unavailableBrowser
            case "UNKNOWN": .unknown
            case "UNSUPPORTED_AUTH_SCHEMA": .unsupportedAuthSchema
            case "UPLOAD_FILES_ELEMENT_TYPE": .uploadFilesElementType
            case "UPLOAD_FILES_DIALOG": .uploadFilesDialog
            case "UPLOAD_FILES_DYNAMIC_ELEMENT": .uploadFilesDynamicElement
            case "UPLOAD_FILES_NAME": .uploadFilesName
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiRequestFailure: "API_REQUEST_FAILURE"
        case .assertionFailure: "ASSERTION_FAILURE"
        case .downloadFileTooLarge: "DOWNLOAD_FILE_TOO_LARGE"
        case .elementNotInteractable: "ELEMENT_NOT_INTERACTABLE"
        case .emailVariableNotDefined: "EMAIL_VARIABLE_NOT_DEFINED"
        case .evaluateJavascript: "EVALUATE_JAVASCRIPT"
        case .evaluateJavascriptContext: "EVALUATE_JAVASCRIPT_CONTEXT"
        case .extractVariable: "EXTRACT_VARIABLE"
        case .forbiddenUrl: "FORBIDDEN_URL"
        case .frameDetached: "FRAME_DETACHED"
        case .inconsistencies: "INCONSISTENCIES"
        case .internalError: "INTERNAL_ERROR"
        case .invalidTypeTextDelay: "INVALID_TYPE_TEXT_DELAY"
        case .invalidUrl: "INVALID_URL"
        case .invalidVariablePattern: "INVALID_VARIABLE_PATTERN"
        case .invisibleElement: "INVISIBLE_ELEMENT"
        case .locateElement: "LOCATE_ELEMENT"
        case .navigateToLink: "NAVIGATE_TO_LINK"
        case .openUrl: "OPEN_URL"
        case .pressKey: "PRESS_KEY"
        case .serverCertificate: "SERVER_CERTIFICATE"
        case .selectOption: "SELECT_OPTION"
        case .stepTimeout: "STEP_TIMEOUT"
        case .subTestNotPassed: "SUB_TEST_NOT_PASSED"
        case .testTimeout: "TEST_TIMEOUT"
        case .tooManyHttpRequests: "TOO_MANY_HTTP_REQUESTS"
        case .unavailableBrowser: "UNAVAILABLE_BROWSER"
        case .unknown: "UNKNOWN"
        case .unsupportedAuthSchema: "UNSUPPORTED_AUTH_SCHEMA"
        case .uploadFilesElementType: "UPLOAD_FILES_ELEMENT_TYPE"
        case .uploadFilesDialog: "UPLOAD_FILES_DIALOG"
        case .uploadFilesDynamicElement: "UPLOAD_FILES_DYNAMIC_ELEMENT"
        case .uploadFilesName: "UPLOAD_FILES_NAME"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBrowserTestResultFailure {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiRequestFailure
        case assertionFailure
        case downloadFileTooLarge
        case elementNotInteractable
        case emailVariableNotDefined
        case evaluateJavascript
        case evaluateJavascriptContext
        case extractVariable
        case forbiddenUrl
        case frameDetached
        case inconsistencies
        case internalError
        case invalidTypeTextDelay
        case invalidUrl
        case invalidVariablePattern
        case invisibleElement
        case locateElement
        case navigateToLink
        case openUrl
        case pressKey
        case serverCertificate
        case selectOption
        case stepTimeout
        case subTestNotPassed
        case testTimeout
        case tooManyHttpRequests
        case unavailableBrowser
        case unknown
        case unsupportedAuthSchema
        case uploadFilesElementType
        case uploadFilesDialog
        case uploadFilesDynamicElement
        case uploadFilesName
        case other(String)
    }
}
