import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPITestResultData: Hashable, Sendable, JSON.Coded {
        public var cert: Datadog.SyntheticsSSLCertificate?
        @Named("eventType")
        public var eventType: Datadog.SyntheticsAPITestResultData.EventType?
        public var failure: Datadog.SyntheticsApiTestResultFailure?
        @Named("httpStatusCode")
        public var httpStatusCode: Int64?
        @Named("requestHeaders")
        public var requestHeaders: [String: JSON]?
        @Named("responseBody")
        public var responseBody: String?
        @Named("responseHeaders")
        public var responseHeaders: [String: JSON]?
        @Named("responseSize")
        public var responseSize: Int64?
        public var timings: Datadog.SyntheticsTiming?

        @inline(never)
        public init(
            cert: Datadog.SyntheticsSSLCertificate? = nil,
            eventType: Datadog.SyntheticsAPITestResultData.EventType? = nil,
            failure: Datadog.SyntheticsApiTestResultFailure? = nil,
            httpStatusCode: Int64? = nil,
            requestHeaders: [String: JSON]? = nil,
            responseBody: String? = nil,
            responseHeaders: [String: JSON]? = nil,
            responseSize: Int64? = nil,
            timings: Datadog.SyntheticsTiming? = nil
        ) {
            self.cert = cert
            self.eventType = eventType
            self.failure = failure
            self.httpStatusCode = httpStatusCode
            self.requestHeaders = requestHeaders
            self.responseBody = responseBody
            self.responseHeaders = responseHeaders
            self.responseSize = responseSize
            self.timings = timings
        }
    }
}

extension Datadog.SyntheticsAPITestResultData.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_scheduled": .notScheduled
            case "scheduled": .scheduled
            case "finished": .finished
            case "finished_with_error": .finishedWithError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notScheduled: "not_scheduled"
        case .scheduled: "scheduled"
        case .finished: "finished"
        case .finishedWithError: "finished_with_error"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsAPITestResultData {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notScheduled
        case scheduled
        case finished
        case finishedWithError
        case other(String)
    }
}
