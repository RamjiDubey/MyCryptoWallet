//
//  AnalyticsTabChartView.swift
//  CryptoWallet
//

import SwiftUI
import Charts

struct AnalyticsTabChartView: View {
    @State private var rawSelectedDate: Date?
    @State private var selectedRange: ChartRange = .oneMonth
    
    var selectedTimeLine: TimeLine? {
        guard let rawSelectedDate else { return nil }
        return TimeLine.mockData(selectedRange).first {
            Calendar.current.isDate(rawSelectedDate, equalTo: $0.date, toGranularity: .month)
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            DateRangePickerView(selectedRange: $selectedRange)
            Chart {
                ForEach(TimeLine.mockData(selectedRange)) { viewMonth in
                    BarMark(
                        x: .value("Month", viewMonth.date, unit: .month),
                        y: .value("Amount", viewMonth.amount)
                    )
                    .foregroundStyle(
                        LinearGradient(colors: [Color.color151515,
                                                Color.color08080A],
                                       startPoint: .top,
                                       endPoint: .bottom))
                }
                ForEach(TimeLine.mockData(selectedRange)) { viewMonth in
                    LineMark(
                        x: .value("Month", viewMonth.date, unit: .month),
                        y: .value("Amount", viewMonth.amount/2)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(Color.color11C17B)
                    .lineStyle(StrokeStyle(lineWidth: 2))
                }
                if let selectedTimeLine {
                    RuleMark(x: .value("Selecte Month", selectedTimeLine.date, unit: .month), yStart: .value("Start", 0), yEnd: .value("End", selectedTimeLine.amount))
                        .foregroundStyle(.white)
                        .lineStyle(StrokeStyle(lineWidth: 2))
                        .annotation(position: .leading, alignment: .top, spacing: 20, overflowResolution: .init(x: .fit(to: .chart), y: .disabled)) {
                            VStack {
                                Text(selectedTimeLine.date, format: .dateTime.day().month(.wide))
                                    .font(.customFont(font: .interDisplay, type: .medium, size: .subheadline))
                                    .foregroundStyle(Color.colorE1E1E1.opacity(0.4))
                                Text("₹ \(selectedTimeLine.amount)")
                                    .font(.customFont(font: .interDisplay, type: .medium, size: .body))
                                    .foregroundStyle(Color.colorE1E1E1.opacity(0.8))
                            }
                        }
                    PointMark(
                        x: .value("Selected Month", selectedTimeLine.date, unit: .month),
                        y: .value("Amount", selectedTimeLine.amount)
                    )
                    .symbol {
                        ZStack {
                            Circle()
                                .fill(Color.white)
                                .frame(width: 10, height: 10)
                            Circle()
                                .stroke(.white, lineWidth: 2)
                                .frame(width: 16, height: 16)
                        }
                    }
                    .foregroundStyle(.white)
                }
            }
            .frame(height: 200)
            .chartYScale(domain: 0...400000)
            .chartXSelection(value: $rawSelectedDate.animation(.easeInOut))
            .chartXAxis(.hidden)
            .chartYAxis(.hidden)
        }
    }
}
