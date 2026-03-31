//
//  Blockable+Extensions.swift
//  Mlem
//
//  Created by Eric Andrews on 2026-02-10.
//

import MlemMiddleware

extension Blockable {
    func toggleBlocked(feedback: Set<FeedbackType>, using foreignApi: ApiClient? = nil, callback: ((Bool) -> Void)? = nil) {
        if feedback.contains(.toast) {
            if !blockedValue {
                ToastModel.main.add(
                    .undoable(
                        "Blocked",
                        icon: .lemmy.block,
                        callback: {
                            self.updateBlocked(false, using: foreignApi ?? api, callback: callback)
                        },
                        color: .themedNegative
                    )
                )
            } else {
                ToastModel.main.add(
                    .undoable(
                        "Unblocked",
                        icon: .lemmy.unblock,
                        callback: {
                            self.updateBlocked(true, using: foreignApi ?? api, callback: callback)
                        },
                        color: .themedPrimary
                    )
                )
            }
        }
        updateBlocked(!blockedValue, using: foreignApi ?? api, callback: callback)
    }
}
