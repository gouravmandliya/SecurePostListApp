//
//  PostRowView.swift
//  SecureListApp
//
//  Created by Gourav Mandliya on 09/01/26.
//

import SwiftUI

struct PostRowView: View {

    let post: Post

    var body: some View {
        HStack {
            Text(post.title.capitalized)
                .font(.headline)
                .foregroundColor(.primary)
            Spacer()
            Image(systemName: "chevron.right")
                          .font(.footnote)
        }
    }
}
