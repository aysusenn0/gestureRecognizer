//
//  ViewController.swift
//  JestAlgilayicilar
//
//  Created by Aysu on 9.02.2026.
//

import UIKit

class ViewController: UIViewController {
    var control = false
    @IBOutlet weak var labelText: UILabel!
    @IBOutlet weak var imageView: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.

        imageView.isUserInteractionEnabled = true  //jestler algılansın

        // tap edildiğinde etkilensin
        let gestureRecognize = UITapGestureRecognizer(
            target: self,
            action: #selector(gorselDegistir)
        )
        imageView.addGestureRecognizer(gestureRecognize)

    }

    @objc func gorselDegistir() {
        if control == false {
            imageView.image = UIImage(named: "mısırlar")
            labelText.text = "Mısırlar"
            control = true
        }
        else {
            imageView.image = UIImage(named: "süslüAt")
            labelText.text = "Süslü At"
            control = false
        }
        print("tap edildi")
    }
}
