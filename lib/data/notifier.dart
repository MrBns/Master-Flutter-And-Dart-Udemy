// valueNotifier :hold the data
// Value listednable builder: listen to data (dont need set state)

import 'package:flutter/material.dart';

ValueNotifier<int> selectedPageNotifier = ValueNotifier(0);

// Lightmode darkmode
ValueNotifier<bool> isDarkModeNotifier = ValueNotifier(true);
