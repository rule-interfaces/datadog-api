public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuite: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var options: Datadog.SyntheticsSuiteOptions
        public var tests: [Datadog.SyntheticsSuiteTest]
        public let type: Datadog.SyntheticsSuite.TypeValue
        public var message: String?
        public var monitorId: Int64?
        public var publicId: String?
        public var tags: [String]?

        public init(
            name: String,
            options: Datadog.SyntheticsSuiteOptions,
            tests: [Datadog.SyntheticsSuiteTest],
            message: String? = nil,
            monitorId: Int64? = nil,
            publicId: String? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.options = options
            self.tests = tests
            self.message = message
            self.monitorId = monitorId
            self.publicId = publicId
            self.tags = tags
            self.type = .suite
        }

        private init(
            name: String,
            options: Datadog.SyntheticsSuiteOptions,
            tests: [Datadog.SyntheticsSuiteTest],
            type: Datadog.SyntheticsSuite.TypeValue,
            message: String?,
            monitorId: Int64?,
            publicId: String?,
            tags: [String]?
        ) {
            self.name = name
            self.options = options
            self.tests = tests
            self.type = type
            self.message = message
            self.monitorId = monitorId
            self.publicId = publicId
            self.tags = tags
        }
    }
}

extension Datadog.SyntheticsSuite.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsSuite {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suite
    }
}
