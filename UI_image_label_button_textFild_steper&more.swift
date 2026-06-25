//
//  ViewController.swift
//  UITest2
//
//  Created by Volodymyr Dziubenko on 23.06.2026.
//

import UIKit

class ViewController: UIViewController {
    
    let image: UIImageView = {
        let image = UIImageView()
        
        image.image = UIImage(systemName: "appletv")
        image.backgroundColor = .green
        image.frame = CGRect(x: 50, y: 60, width: 100, height: 100)
        
        return image
    }()
    
    let button: UIButton = {
        let button = UIButton()
        
        button.setTitle("Push", for: .normal)
        button.setTitleColor(.red, for: .normal)
        button.backgroundColor = .green
        button.frame = CGRect(x: 200, y: 60, width: 100, height: 100)
        
        button.layer.cornerRadius = 10
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.red.cgColor
        
        return button
    }()
    
    let switchView: UISwitch = {
        let switchies = UISwitch()
        switchies.isOn = true
        switchies.onTintColor = .systemMint
        switchies.frame = CGRect(x: 300, y: 200, width: 0, height: 0)
        return switchies
    }()
    
    let steper: UIStepper = {
        let steper = UIStepper()
        steper.isContinuous = true
        steper.tintColor = .systemPink
        steper.value = 0
        steper.maximumValue = 10
        steper.minimumValue = 0
        steper.stepValue = 1
        steper.frame = CGRect(x: 150, y: 200, width: 0, height: 0)
        return steper
    }()
    
    var label: UILabel = {
        let label = UILabel()
        label.text = "1.0"
        label.frame = CGRect(x: 50, y: 200, width: 100, height: 20)
        
        return label
    }()
    
    let progressView: UIProgressView = {
        let progress = UIProgressView()
        progress.progress = 0.5
        progress.setProgress(0.2, animated: true)
        progress.frame = CGRect(x: 50, y: 300, width: 300, height: 30)
        return progress
    }()
    
    let view1: UIView = {
        let view = UIView()
        view.backgroundColor = .gray
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let view2: UIView = {
        let view = UIView()
        view.backgroundColor = .systemPink
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let view3: UIView = {
        let view = UIView()
        view.backgroundColor = .brown
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let textFild: UITextField = {
        let textFild = UITextField()
        textFild.placeholder = "Enter your name"
        textFild.borderStyle = .line
        textFild.translatesAutoresizingMaskIntoConstraints = false
        textFild.tag = 1
        return textFild
    }()
    
    let textFildAge: UITextField = {
        let textFild = UITextField()
        textFild.placeholder = "Enter your age"
        textFild.borderStyle = .line
        textFild.translatesAutoresizingMaskIntoConstraints = false
        textFild.tag = 2
        return textFild
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupConstraints()
    }
    
    
    private func setupUI() {
        view.addSubview(image)
        view.addSubview(button)
        view.addSubview(switchView)
        view.addSubview(steper)
        view.addSubview(label)
        view.addSubview(progressView)
        
        view.addSubview(view1)
        view.addSubview(view2)
        view.addSubview(view3)
        
        
        textFild.delegate = self
        textFildAge.delegate = self
        
        textFildAge.clearButtonMode = .whileEditing
        
        view.addSubview(textFild)
        view.addSubview(textFildAge)
        
        button.addTarget(self, action: #selector(tupme), for: .touchUpInside)
        switchView.addTarget(self, action: #selector(switchAction(sender:)), for: .valueChanged)
        steper.addTarget(self, action: #selector(step(sender:)), for: .valueChanged)
    }
    
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            view1.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            view1.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            view1.heightAnchor.constraint(equalToConstant: 200),
            view1.widthAnchor.constraint(equalToConstant: 150),
            
            view2.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            view2.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            view2.topAnchor.constraint(equalTo: view1.bottomAnchor, constant: 20),
            view2.heightAnchor.constraint(equalToConstant: 50),
            
            view3.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            view3.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            view3.topAnchor.constraint(equalTo: view2.bottomAnchor, constant: 25),
            view3.heightAnchor.constraint(equalToConstant: 50),
            
            textFild.topAnchor.constraint(equalTo: view3.bottomAnchor, constant: 30),
            textFild.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            textFild.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -180),
            
            textFildAge.topAnchor.constraint(equalTo: view3.bottomAnchor, constant: 30),
            textFildAge.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 250),
            textFildAge.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10)
            
          
        ])
    }
    
    
    @objc func tupme() {
        image.isHidden = !image.isHidden
    }
    
    @objc func switchAction(sender: UISwitch) {
        if sender.isOn {
            view.backgroundColor = .systemMint
        } else {
            view.backgroundColor = .white
        }
    }
    
    @objc func step(sender: UIStepper) {
        label.text = "\(sender.value)"
        
        let valProgress = sender.value / 10
        progressView.setProgress(Float(valProgress), animated: true)
    }
}


extension ViewController: UITextFieldDelegate {
   
    // MARK: 1
    /// вызыввается когда поле активно позволяет редактировать true / false
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        print("1-textFieldShouldBeginEditing №:\(textField.tag)")
        return true
    }
    
    // MARK: 2
    /// отслеживает редактирование поля
    func textFieldDidBeginEditing(_ textField: UITextField) {
        print("2-textFieldDidBeginEditing №:\(textField.tag)")
    }
    
    // MARK: 3
    /// когда курсор уходит с поля true / false
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        print("3-textFieldShouldEndEditing №:\(textField.tag)")
        return true
    }
    
    // MARK: 4
    /// после окончания редактирования
    func textFieldDidEndEditing(_ textField: UITextField) {
        print("")
    }
    
    // MARK: 5
    /// при изменении текста позволяет контролировать фильтровать измену текста - true / false
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        print("5-textField №:\(textField.tag)")
        return true
    }
    
    // MARK: 6
    /// при нажатии кнопи-Х очистки  - true / false
    func textFieldShouldClear(_ textField: UITextField) -> Bool {
        print("6-textFieldShouldClear №:\(textField.tag)")
        return true
    }
    
    // MARK: 7
    /// вызов когда кнопка Enter для скрытия клавиатуры
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        print("7-textFieldShouldReturn №:\(textField.tag)")
        return true
    }
}
