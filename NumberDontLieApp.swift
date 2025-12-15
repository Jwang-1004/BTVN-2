//
//  NumberDontLieApp.swift
//  NumberDontLie
//
//  Created by Giang Võ Nguyễn Trường on 15/12/25.
//

import SwiftUI

@main
struct NumberDontLieApp: App {
    var body: some Scene {
        WindowGroup {
            Practice02View()
        }
    }
}
import SwiftUI

struct Practice02View: View {
    // --- 1. Khai báo biến trạng thái (State) ---
    @State private var inputText: String = "" // Lưu chuỗi người dùng nhập
    @State private var itemCount: Int = 0     // Lưu số lượng item cần vẽ
    @State private var showAlert: Bool = false // Trạng thái hiển thị thông báo lỗi
    
    var body: some View {
        VStack(spacing: 20) {
            
            // --- 2. Tiêu đề ---
            Text("Đừng nhập số gì hết plz")
                .font(.system(size: 24, weight: .semibold))
                .padding(.top, 20)
            
            // --- 3. Khu vực nhập liệu (TextField + Button) ---
            HStack(spacing: 15) {
                // Ô nhập liệu
                TextField("Nhập số chứ đừng nhập chữ", text: $inputText)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )
                    .keyboardType(.default)
                
                // Nút "Tạo"
                Button(action: {
                    handleCreateButton()
                }) {
                    Text("Tạo")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 25)
                        .background(Color.purple)
                        .cornerRadius(10)
                }
            }
            .padding(.horizontal)
            
            // --- 4. Danh sách hiển thị (ScrollView) ---
            ScrollView {
                VStack(spacing: 15) {
                    // Vòng lặp tạo ra các thẻ đỏ dựa trên số lượng itemCount
                    ForEach(0..<itemCount, id: \.self) { index in
                        Text("\(index + 1)") // Số thứ tự (bắt đầu từ 1)
                            .font(.title2.bold())
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity) // Rộng full màn hình
                            .frame(height: 60)          // Chiều cao cố định
                            .background(Color.red)      // Màu đỏ giống ảnh
                            .cornerRadius(30)           // Bo tròn 2 đầu (Capsule)
                            .shadow(radius: 2)
                    }
                }
                .padding()
            }
            
            Spacer()
        }
        // --- 5. Thông báo lỗi (Alert) ---
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("Thông báo"),
                message: Text("Dữ liệu bạn nhập không hợp lệ"),
                dismissButton: .default(Text("OK"))
            )
        }
    }
    
    // --- 6. Logic xử lý nút bấm ---
    func handleCreateButton() {
        // Cố gắng ép kiểu chuỗi nhập vào thành số nguyên (Int)
        if let number = Int(inputText), number > 0 {
            // Nếu thành công và số > 0
            self.itemCount = number
            // Ẩn bàn phím sau khi tạo xong (tuỳ chọn)
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        } else {
            // Nếu thất bại (nhập chữ, hoặc để trống, hoặc số <= 0)
            self.itemCount = 0 // Xóa danh sách cũ (nếu muốn)
            self.showAlert = true // Bật thông báo lỗi
        }
    }
}

// Preview để xem trước
struct Practice02View_Previews: PreviewProvider {
    static var previews: some View {
        Practice02View()
    }
}
