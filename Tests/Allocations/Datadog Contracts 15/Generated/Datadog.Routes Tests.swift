#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_15
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts15.V1.Tags.Hosts.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Tags.Hosts.List.route) }
            Self.record("DatadogContracts15.V1.Tags.Hosts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Tags.Hosts.Get.route) }
            Self.record("DatadogContracts15.V1.Tags.Hosts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Tags.Hosts.Update.route) }
            Self.record("DatadogContracts15.V1.Tags.Hosts.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Tags.Hosts.Replace.route) }
            Self.record("DatadogContracts15.V1.Tags.Hosts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Tags.Hosts.Delete.route) }
            Self.record("DatadogContracts15.V1.Usage.BillableSummary.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V1.Usage.BillableSummary.Get.route) }
            Self.record("DatadogContracts15.V1.Usage.HourlyAttribution.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V1.Usage.HourlyAttribution.Get.route) }
            Self.record("DatadogContracts15.V1.Usage.LogsByIndex.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Usage.LogsByIndex.Get.route) }
            Self.record("DatadogContracts15.V1.Usage.MonthlyAttribution.Get.route", expected: 3) { Benchmark.consume(DatadogContracts15.V1.Usage.MonthlyAttribution.Get.route) }
            Self.record("DatadogContracts15.V1.Usage.Summary.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Usage.Summary.Get.route) }
            Self.record("DatadogContracts15.V1.Usage.TopAvgMetrics.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Usage.TopAvgMetrics.Get.route) }
            Self.record("DatadogContracts15.V1.User.List.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.User.List.route) }
            Self.record("DatadogContracts15.V1.User.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.User.Create.route) }
            Self.record("DatadogContracts15.V1.User.Get.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.User.Get.route) }
            Self.record("DatadogContracts15.V1.User.Update.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.User.Update.route) }
            Self.record("DatadogContracts15.V1.User.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.User.Delete.route) }
            Self.record("DatadogContracts15.V1.Validate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Validate.Run.route) }
            Self.record("DatadogContracts15.V1.Input.Create.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Input.Create.route) }
            Self.record("DatadogContracts15.V1.Input.CreateLogplex.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Input.CreateLogplex.route) }
            Self.record("DatadogContracts15.V1.Input.CreateText.route", expected: 2) { Benchmark.consume(DatadogContracts15.V1.Input.CreateText.route) }
        }
    }
#endif
