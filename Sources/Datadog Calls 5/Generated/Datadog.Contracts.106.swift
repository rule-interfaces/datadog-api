public import Datadog_Calls_1

extension Datadog.Path.V2.Synthetics.Test {
    public struct Files: Sendable {
        package let contract: DatadogContracts.API
        package let publicId: String
    }
}

extension Datadog.Path.V2.Synthetics.Test {
    public var files: Datadog.Path.V2.Synthetics.Test.Files { .init(contract: contract, publicId: publicId) }
}
