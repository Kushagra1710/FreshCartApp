

import SwiftUI
import CountryPickerView

struct CountryPickerUI: UIViewControllerRepresentable {
    @Binding var country: Country?
    
    typealias UIViewControllerType = UIViewController
    
    func makeUIViewController(context: Context) -> UIViewController {
        let controller = UIViewController()
        let pickerView = CountryPickerView()
        pickerView.delegate = context.coordinator
        pickerView.showCountryCodeInView = true
        pickerView.showPhoneCodeInView = true
        pickerView.setCountryByCode("IN")
        
        controller.view.addSubview(pickerView)
        pickerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            pickerView.centerXAnchor.constraint(equalTo: controller.view.centerXAnchor),
            pickerView.centerYAnchor.constraint(equalTo: controller.view.centerYAnchor)
        ])
        
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, CountryPickerViewDelegate {
        var parent: CountryPickerUI
        
        init(_ parent: CountryPickerUI) {
            self.parent = parent
        }
        
        func countryPickerView(_ countryPickerView: CountryPickerView, didSelectCountry country: Country) {
            parent.country = country
        }
    }
}
