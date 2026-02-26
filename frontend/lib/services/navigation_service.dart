// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

/// Global navigator key — allows navigation from outside the widget tree
/// (e.g. from Dio interceptors, services).
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
