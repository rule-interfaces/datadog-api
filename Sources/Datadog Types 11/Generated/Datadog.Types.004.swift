public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCoverageRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FilesCoverageRequestAttributes
        public let type: Datadog.FilesCoverageRequestData.TypeValue

        public init(attributes: Datadog.FilesCoverageRequestAttributes) {
            self.attributes = attributes
            self.type = .ciAppCoverageFilesRequest
        }

        private init(attributes: Datadog.FilesCoverageRequestAttributes, type: Datadog.FilesCoverageRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FilesCoverageRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FilesCoverageRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ciAppCoverageFilesRequest = "ci_app_coverage_files_request"
    }
}
