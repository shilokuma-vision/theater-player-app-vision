//
//  LicensesView.swift
//  TheaterPlayer
//
//  ライセンス（ライブラリのウィンドウから開く）。アプリ自身の著作権表示と、使っているオープンソースのソフトウェア、この版のソースの入手先。
//

import SwiftUI

struct LicensesView: View {
    var body: some View {
        List {
            // プライバシーポリシーとサポート（アプリの中から開けるようにする。ガイドライン 5.1.1(i)）
            Section {
                Link(destination: AppLinks.privacyPolicy) {
                    Label("Privacy Policy", systemImage: "hand.raised")
                }
                Link(destination: AppLinks.support) {
                    Label("Support", systemImage: "questionmark.circle")
                }
            }
            // アプリ自身の著作権表示（All rights reserved。リポジトリの LICENSE）。表示は訳さずにそのまま出す
            Section("Copyright") {
                Text(verbatim: AppCopyright.notice)
                    .font(.headline)
                    .accessibilityIdentifier("licenses_copyright")
                Text(
                    """
                    This app is not open source. Its source code is public, but you may not copy, modify, redistribute, \
                    or submit the app or its source code to any app store without written permission from the copyright holder, \
                    except as described below for FFmpeg. \
                    The open source software below stays under its own licenses.
                    """
                )
                .font(.callout)
            }
            // FFmpeg の LGPL 2.1 が求める表示。第 6 条の作り直しと解析の許可は、アプリが All rights reserved でも残す（LICENSE の「FFmpeg and the LGPL」）
            Section {
                Text(
                    """
                    This app uses the following open source software. \
                    FFmpeg is distributed under the GNU Lesser General Public License version 2.1 or later \
                    and is statically linked into this app. \
                    As that license requires, you may use the source code of this version to modify this app for your own use \
                    and rebuild it with a modified FFmpeg, and reverse engineer this app to debug such modifications. \
                    The source code of this version (the app, and the scripts and patches that build FFmpeg) \
                    and the source distributions of FFmpeg and dav1d are available from the GitHub release.
                    """
                )
                .font(.callout)
                // FFmpeg の LGPL の遵守のチェックリスト（https://ffmpeg.org/legal.html の 10）が about box に求める一文。訳さずにそのまま出す
                Text(verbatim: OpenSourceLicenses.ffmpegNotice)
                    .font(.callout)
                Link(destination: OpenSourceLicenses.release) {
                    Label("Source Code of This Version (\(OpenSourceLicenses.appVersion))", systemImage: "arrow.down.doc")
                }
            }
            Section("Software") {
                ForEach(OpenSourceLicenses.components) { component in
                    NavigationLink {
                        LicenseDetail(component: component)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(verbatim: "\(component.name) \(component.version)").font(.headline)
                            Text(component.license).font(.subheadline).foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
        .navigationTitle("Licenses")
    }
}

/// 1 つのソフトウェアの説明と、ライセンスの全文
struct LicenseDetail: View {
    let component: OpenSourceComponent

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(verbatim: "\(component.name) \(component.version)").font(.title2.weight(.semibold))
                    Text(component.license).font(.headline)
                    Text(component.copyright).font(.subheadline).foregroundStyle(.secondary)
                }
                Text(component.usage)
                Link(destination: component.source) {
                    Label("Original Source Code", systemImage: "link")
                }
                Divider()
                Text(component.licenseText ?? String(localized: "Couldn’t load the full license text."))
                    .font(.system(.footnote, design: .monospaced))
                    .textSelection(.enabled)
            }
            .padding(28)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .navigationTitle(component.name)
    }
}
