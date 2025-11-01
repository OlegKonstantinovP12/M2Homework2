//
//  ViewController.swift
//  M2Homework2
//
//  Created by Oleg Konstantinov on 01.11.2025.
//

import UIKit

class ViewController: UIViewController {
    private lazy var messageLabel = createTextLabel(text: "Сообщение", font: .boldSystemFont(ofSize: 20))
    private lazy var emailTextField = createTextFields(placeholder: "Email")
    private lazy var themeTextField = createTextFields(placeholder: " Тема")
    private lazy var contentLabel = createTextLabel(text: "Содержимое")
    
    
    private var topImageView: UIImageView = {
        let image = UIImageView()
        image.image = UIImage(named: "img1")
        image.translatesAutoresizingMaskIntoConstraints = false
        image.layer.cornerRadius = 30
        image.clipsToBounds = true
        return image
    }()
    
   private var contentTextView: UITextView = {
       let textView = UITextView()
       textView.translatesAutoresizingMaskIntoConstraints = false
       textView.backgroundColor = .antiFlashWhite
       textView.layer.cornerRadius = 25
       textView.font = .systemFont(ofSize: 16)
       textView.text = "Это UITextView, здесь можно писать много текста, насчет внутренних отступов пока не переживаем, делаем стандартный"
       textView.textContainerInset = UIEdgeInsets(top: 15, left: 12, bottom: 8, right: 8)
       return textView
    }()
    
    private var sendButton: UIButton = {
        let button = UIButton()
        button.setTitle("Отправить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .black
        button.layer.cornerRadius = 25
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        view.addSubview(topImageView)
        view.addSubview(messageLabel)
        view.addSubview(emailTextField)
        view.addSubview(themeTextField)
        view.addSubview(contentLabel)
        view.addSubview(contentTextView)
        view.addSubview(sendButton)
        createConstraints()
    }
    
    private func createTextLabel(text: String, font: UIFont = .systemFont(ofSize: 16)) -> UILabel {
        let textLabel = UILabel()
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        textLabel.text = text
        textLabel.font = font
        return textLabel
    }
    
    private func createTextFields(placeholder: String, height: CGFloat = 50) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.backgroundColor = .antiFlashWhite
        textField.layer.cornerRadius = 25
        
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.heightAnchor.constraint(equalToConstant: height).isActive = true
        
        textField.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        textField.leftViewMode = .always
        
        textField.rightView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        textField.rightViewMode = .always
  
        return textField
    }
    
    private func createConstraints() {
        NSLayoutConstraint.activate(
            [//Create constraints UIImageView
                topImageView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                topImageView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                topImageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 26),
                topImageView.heightAnchor.constraint(equalToConstant: view.bounds.height / 3.5),
                //Create constraints UILabel
                messageLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                messageLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                messageLabel.topAnchor.constraint(equalTo: topImageView.bottomAnchor, constant: 23),
                //Create constraints UITextField
                emailTextField.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                emailTextField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                emailTextField.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 20),
                //Create constraints UITextField
                themeTextField.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                themeTextField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                themeTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 19),
                //Create constraints UILabel
                contentLabel.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 39),
                contentLabel.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                contentLabel.topAnchor.constraint(equalTo: themeTextField.bottomAnchor, constant: 23),
                //Create constraints UITextView
                contentTextView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                contentTextView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                contentTextView.topAnchor.constraint(equalTo: contentLabel.bottomAnchor, constant: 8),
                contentTextView.heightAnchor.constraint(equalToConstant: 134),
                //Create constraints UIButton
                sendButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 20),
                sendButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
                sendButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
                sendButton.heightAnchor.constraint(equalToConstant: 50)
            ]
        )
    }
}
