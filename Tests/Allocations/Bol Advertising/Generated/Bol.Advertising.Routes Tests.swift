#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Advertising
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BolAdvertisingContracts.API.Campaigns.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Campaigns.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.Campaigns.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Campaigns.Create.route) }
            Self.record("BolAdvertisingContracts.API.Campaigns.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Campaigns.Update.route) }
            Self.record("BolAdvertisingContracts.API.AdGroups.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AdGroups.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.AdGroups.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AdGroups.Create.route) }
            Self.record("BolAdvertisingContracts.API.AdGroups.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AdGroups.Update.route) }
            Self.record("BolAdvertisingContracts.API.Ads.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Ads.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.Ads.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Ads.Create.route) }
            Self.record("BolAdvertisingContracts.API.Ads.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Ads.Update.route) }
            Self.record("BolAdvertisingContracts.API.Keywords.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Keywords.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.Keywords.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Keywords.Create.route) }
            Self.record("BolAdvertisingContracts.API.Keywords.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Keywords.Update.route) }
            Self.record("BolAdvertisingContracts.API.NegativeKeywords.List.Run.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeKeywords.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.NegativeKeywords.Create.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeKeywords.Create.route) }
            Self.record("BolAdvertisingContracts.API.NegativeKeywords.Delete.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeKeywords.Delete.route) }
            Self.record("BolAdvertisingContracts.API.TargetCategories.List.Run.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.TargetCategories.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.TargetCategories.Create.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.TargetCategories.Create.route) }
            Self.record("BolAdvertisingContracts.API.TargetCategories.Update.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.TargetCategories.Update.route) }
            Self.record("BolAdvertisingContracts.API.NegativeTargetCategories.List.Run.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeTargetCategories.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.NegativeTargetCategories.Create.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeTargetCategories.Create.route) }
            Self.record("BolAdvertisingContracts.API.NegativeTargetCategories.Delete.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.NegativeTargetCategories.Delete.route) }
            Self.record("BolAdvertisingContracts.API.TargetProducts.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.TargetProducts.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.TargetProducts.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.TargetProducts.Create.route) }
            Self.record("BolAdvertisingContracts.API.TargetProducts.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.TargetProducts.Update.route) }
            Self.record("BolAdvertisingContracts.API.Expressions.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Expressions.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.Expressions.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Expressions.Create.route) }
            Self.record("BolAdvertisingContracts.API.Expressions.Delete.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.Expressions.Delete.route) }
            Self.record("BolAdvertisingContracts.API.CampaignBudgets.List.Run.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.CampaignBudgets.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.AccountBudgets.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AccountBudgets.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.AccountBudgets.Create.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AccountBudgets.Create.route) }
            Self.record("BolAdvertisingContracts.API.AccountBudgets.Update.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.AccountBudgets.Update.route) }
            Self.record("BolAdvertisingContracts.API.BudgetSettings.Get.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.BudgetSettings.Get.route) }
            Self.record("BolAdvertisingContracts.API.BudgetSettings.Replace.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.BudgetSettings.Replace.route) }
            Self.record("BolAdvertisingContracts.API.FreeCredits.List.Run.route", expected: 4) { Benchmark.consume(BolAdvertisingContracts.API.FreeCredits.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.BillingAdvertiser.List.Run.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.BillingAdvertiser.List.Run.route) }
            Self.record("BolAdvertisingContracts.API.Performance.TargetPage.Get.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.Performance.TargetPage.Get.route) }
            Self.record("BolAdvertisingContracts.API.Performance.Advertiser.Get.route", expected: 3) { Benchmark.consume(BolAdvertisingContracts.API.Performance.Advertiser.Get.route) }
            Self.record("BolAdvertisingContracts.API.Performance.SearchTerm.Get.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.Performance.SearchTerm.Get.route) }
            Self.record("BolAdvertisingContracts.API.Performance.Category.Get.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.Performance.Category.Get.route) }
            Self.record("BolAdvertisingContracts.API.Performance.Get.route", expected: 5) { Benchmark.consume(BolAdvertisingContracts.API.Performance.Get.route) }
            Self.record("BolAdvertisingContracts.API.Insights.SearchTerms.Get.route", expected: 3) { Benchmark.consume(BolAdvertisingContracts.API.Insights.SearchTerms.Get.route) }
            Self.record("BolAdvertisingContracts.API.Insights.Categories.Get.route", expected: 3) { Benchmark.consume(BolAdvertisingContracts.API.Insights.Categories.Get.route) }
            Self.record("BolAdvertisingContracts.API.Insights.Pdps.Get.route", expected: 3) { Benchmark.consume(BolAdvertisingContracts.API.Insights.Pdps.Get.route) }
            Self.record("BolAdvertisingContracts.API.BulkReports.Create.route", expected: 2) { Benchmark.consume(BolAdvertisingContracts.API.BulkReports.Create.route) }
            Self.record("BolAdvertisingContracts.API.BulkReports.Get.route", expected: 2) { Benchmark.consume(BolAdvertisingContracts.API.BulkReports.Get.route) }
        }
    }
#endif
