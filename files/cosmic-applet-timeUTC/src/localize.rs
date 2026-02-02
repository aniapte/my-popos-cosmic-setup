// Copyright 2023 System76 <info@system76.com>
// SPDX-License-Identifier: GPL-3.0-only

// Simplified localization - no translations needed for UTC time applet
#[macro_export]
macro_rules! fl {
    ($message_id:literal) => {{
        $message_id
    }};

    ($message_id:literal, $($args:expr),*) => {{
        format!($message_id, $($args), *)
    }};
}

pub fn localize() {
    // No-op: UTC time applet doesn't need localization
}
