import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPISubtestStep: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("subtestPublicId")
        public var subtestPublicId: String
        public let subtype: Datadog.SyntheticsAPISubtestStep.Subtype
        @Named("allowFailure")
        public var allowFailure: Bool?
        @Named("alwaysExecute")
        public var alwaysExecute: Bool?
        @Named("exitIfSucceed")
        public var exitIfSucceed: Bool?
        @Named("extractedValuesFromScript")
        public var extractedValuesFromScript: String?
        public var id: String?
        @Named("isCritical")
        public var isCritical: Bool?
        public var retry: Datadog.SyntheticsTestOptionsRetry?

        public init(
            name: String,
            subtestPublicId: String,
            allowFailure: Bool? = nil,
            alwaysExecute: Bool? = nil,
            exitIfSucceed: Bool? = nil,
            extractedValuesFromScript: String? = nil,
            id: String? = nil,
            isCritical: Bool? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil
        ) {
            self.name = name
            self.subtestPublicId = subtestPublicId
            self.allowFailure = allowFailure
            self.alwaysExecute = alwaysExecute
            self.exitIfSucceed = exitIfSucceed
            self.extractedValuesFromScript = extractedValuesFromScript
            self.id = id
            self.isCritical = isCritical
            self.retry = retry
            self.subtype = .playSubTest
        }

        private init(
            name: String,
            subtestPublicId: String,
            subtype: Datadog.SyntheticsAPISubtestStep.Subtype,
            allowFailure: Bool?,
            alwaysExecute: Bool?,
            exitIfSucceed: Bool?,
            extractedValuesFromScript: String?,
            id: String?,
            isCritical: Bool?,
            retry: Datadog.SyntheticsTestOptionsRetry?
        ) {
            self.name = name
            self.subtestPublicId = subtestPublicId
            self.subtype = subtype
            self.allowFailure = allowFailure
            self.alwaysExecute = alwaysExecute
            self.exitIfSucceed = exitIfSucceed
            self.extractedValuesFromScript = extractedValuesFromScript
            self.id = id
            self.isCritical = isCritical
            self.retry = retry
        }
    }
}

extension Datadog.SyntheticsAPISubtestStep.Subtype {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAPISubtestStep {
    public enum Subtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case playSubTest
    }
}
