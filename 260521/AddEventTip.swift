//
//  AddEventTip.swift
//  260521
//
//  Created by 114-2Workshop11 on 2026/6/9.
//

import SwiftUI
import TipKit

struct AddEventTip: Tip {
    
    var title: Text {
        Text("記錄今天的壓力事件")
    }
    
    var message: Text? {
        Text("選擇工作、壓力來源和崩潰程度後，按下「記錄今天」就會累積離職點數。")
    }
}
