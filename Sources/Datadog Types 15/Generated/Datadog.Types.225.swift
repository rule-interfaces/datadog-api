public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCI: Hashable, Sendable, JSON.Coded {
        public var pipeline: Datadog.SyntheticsTestResultCIPipeline?
        public var provider: Datadog.SyntheticsTestResultCIProvider?
        public var stage: Datadog.SyntheticsTestResultCIStage?
        public var workspacePath: String?

        public init(
            pipeline: Datadog.SyntheticsTestResultCIPipeline? = nil,
            provider: Datadog.SyntheticsTestResultCIProvider? = nil,
            stage: Datadog.SyntheticsTestResultCIStage? = nil,
            workspacePath: String? = nil
        ) {
            self.pipeline = pipeline
            self.provider = provider
            self.stage = stage
            self.workspacePath = workspacePath
        }
    }
}
