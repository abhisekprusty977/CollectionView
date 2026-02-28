import UIKit
struct ModelCollectionFlowLayout {
    var title:String = ""
    var image:UIImage!
}
class ViewController: UIViewController {

    var arrData = [ModelCollectionFlowLayout]()
    @IBOutlet var collectionView: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
        collectData()
       
       self.collectionView.showsHorizontalScrollIndicator = false
        collectionView.register(UINib.init(nibName: "CollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "Cell")
        
        let floawLayout = UPCarouselFlowLayout()
        floawLayout.itemSize = CGSize(width: UIScreen.main.bounds.size.width - 60.0, height: collectionView.frame.size.height)
        floawLayout.scrollDirection = .horizontal
        floawLayout.sideItemScale = 0.8
        floawLayout.sideItemAlpha = 1.0
        floawLayout.spacingMode = .fixed(spacing: 5.0)
        collectionView.collectionViewLayout = floawLayout

    }

    func collectData(){
        arrData = [
        ModelCollectionFlowLayout(title: "Australia", image: #imageLiteral(resourceName: "Australia")),
        ModelCollectionFlowLayout(title: "America", image: #imageLiteral(resourceName: "America")),
        ModelCollectionFlowLayout(title: "England", image: #imageLiteral(resourceName: "England")),
        ModelCollectionFlowLayout(title: "Sydney", image: #imageLiteral(resourceName: "Sydney")),
        ModelCollectionFlowLayout(title: "Netherland", image: #imageLiteral(resourceName: "Netherland")),
        ModelCollectionFlowLayout(title: "New Zealand", image: #imageLiteral(resourceName: "New Zealand")),
        ModelCollectionFlowLayout(title: "Thailand", image: #imageLiteral(resourceName: "Thailand")),
        ]
    }
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        let layout = self.collectionView.collectionViewLayout as! UPCarouselFlowLayout
        let pageSide = (layout.scrollDirection == .horizontal) ? self.pageSize.width : self.pageSize.height
        let offset = (layout.scrollDirection == .horizontal) ? scrollView.contentOffset.x : scrollView.contentOffset.y
        currentPage = Int(floor((offset - pageSide / 2) / pageSide) + 1)
    }
    fileprivate var currentPage: Int = 0 {
        didSet {
            print("page at centre = \(currentPage)")
        }
    }
    
    fileprivate var pageSize: CGSize {
        let layout = self.collectionView.collectionViewLayout as! UPCarouselFlowLayout
        var pageSize = layout.itemSize
        if layout.scrollDirection == .horizontal {
            pageSize.width += layout.minimumLineSpacing
        } else {
            pageSize.height += layout.minimumLineSpacing
        }
        return pageSize
    }
}

extension ViewController: UICollectionViewDelegate, UICollectionViewDataSource{
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
         let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as! CollectionViewCell
        cell.img.image = arrData[indexPath.row].image
        cell.lblTitle.text = arrData[indexPath.row].title
        return cell
    }
    
    
    
    
    
}
