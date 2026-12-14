import '../models/listing.dart';

class ListingService {
  static const categories = [
    'Telefoni',
    'Slušalice',
    'Patike',
    'Lopte',
    'Laptopovi',
    'Satovi',
  ];

  Future<List<Listing>> getListings() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mock;
  }

  Future<Listing> createListing(Listing listing) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return listing;
  }

  static Listing _l(int id, String title, double price, String category,
          String condition, String city, String seller, String description) =>
      Listing(
        id: id,
        title: title,
        price: price,
        category: category,
        condition: condition,
        city: city,
        sellerName: seller,
        description: description,
      );

  static final List<Listing> _mock = [
    // Telefoni
    _l(1, 'iPhone 13 128GB', 62000, 'Telefoni', 'Odlično stanje', 'Novi Sad', 'Marko',
        'Korišćen godinu dana, uvek u maski i sa zaštitnim staklom. Baterija 91%.'),
    _l(2, 'Samsung Galaxy S21', 38000, 'Telefoni', 'Dobro stanje', 'Beograd', 'Jelena',
        'Ispravan, sitne ogrebotine na ramu. Dolazi sa punjačem.'),
    _l(3, 'Xiaomi Redmi Note 12', 19000, 'Telefoni', 'Dobro stanje', 'Kragujevac', 'Milica',
        '128GB, dual SIM, bez oštećenja ekrana.'),
    _l(4, 'Google Pixel 7', 41000, 'Telefoni', 'Odlično stanje', 'Niš', 'Stefan',
        '128GB, odblokiran, odlična kamera, uz originalnu kutiju.'),
    _l(5, 'OnePlus Nord 3', 33000, 'Telefoni', 'Kao novo', 'Subotica', 'Ivana',
        '256GB, korišćen par meseci, uz brzi punjač.'),

    // Slušalice
    _l(6, 'Sony WH-1000XM4', 21000, 'Slušalice', 'Odlično stanje', 'Niš', 'Nikola',
        'Bežične slušalice sa poništavanjem buke, uz originalnu kutiju i futrolu.'),
    _l(7, 'AirPods Pro 2', 24000, 'Slušalice', 'Kao novo', 'Novi Sad', 'Ana',
        'Korišćene nekoliko puta, kupljene u inostranstvu.'),
    _l(8, 'JBL Tune 510BT', 4500, 'Slušalice', 'Dobro stanje', 'Beograd', 'Luka',
        'Bežične on-ear slušalice, baterija traje oko 40 sati.'),
    _l(9, 'Bose QuietComfort 45', 28000, 'Slušalice', 'Odlično stanje', 'Beograd', 'Dragana',
        'Vrhunsko poništavanje buke, udobne za duže slušanje.'),
    _l(10, 'Samsung Galaxy Buds2', 8500, 'Slušalice', 'Dobro stanje', 'Čačak', 'Vuk',
        'Bubice sa ANC-om, sa punjačem i dodatnim gumicama.'),

    // Patike
    _l(11, 'Nike Air Max 90 (br. 43)', 11000, 'Patike', 'Dobro stanje', 'Novi Sad', 'Đorđe',
        'Nošene tokom jedne sezone, đon u odličnom stanju.'),
    _l(12, 'Adidas Ultraboost 22 (br. 42)', 14000, 'Patike', 'Odlično stanje', 'Beograd', 'Tamara',
        'Patike za trčanje, nošene nekoliko puta.'),
    _l(13, 'Puma RS-X (br. 44)', 7500, 'Patike', 'Dobro stanje', 'Kraljevo', 'Aleksa',
        'Retro model, blago vidljivi tragovi nošenja.'),
    _l(14, 'New Balance 574 (br. 41)', 8500, 'Patike', 'Kao novo', 'Niš', 'Sara',
        'Obuvene samo jednom, uz originalnu kutiju.'),
    _l(15, 'Jordan 1 Mid (br. 45)', 17000, 'Patike', 'Odlično stanje', 'Beograd', 'Filip',
        'Kolekcionarski model, čuvane u kutiji.'),

    // Lopte
    _l(16, 'Adidas Champions League lopta', 5500, 'Lopte', 'Kao novo', 'Novi Sad', 'Nemanja',
        'Fudbalska lopta veličine 5, korišćena na jednom meču.'),
    _l(17, 'Nike Strike fudbalska lopta', 3500, 'Lopte', 'Dobro stanje', 'Zrenjanin', 'Mladen',
        'Treninzi na veštačkoj travi, drži vazduh.'),
    _l(18, 'Spalding NBA košarkaška lopta', 4800, 'Lopte', 'Dobro stanje', 'Beograd', 'Jovan',
        'Veličina 7, dobar grip, korišćena u sali.'),
    _l(19, 'Mikasa V200W odbojkaška lopta', 4200, 'Lopte', 'Odlično stanje', 'Šabac', 'Katarina',
        'Zvanična lopta za odbojku, retko korišćena.'),
    _l(20, 'Wilson Evolution košarkaška lopta', 9000, 'Lopte', 'Kao novo', 'Novi Sad', 'Uroš',
        'Kožna lopta za dvoranu, kupljena pre dva meseca.'),

    // Laptopovi
    _l(21, 'Lenovo ThinkPad T480', 32000, 'Laptopovi', 'Dobro stanje', 'Beograd', 'Bojan',
        'i5, 16GB RAM, 256GB SSD, nova baterija.'),
    _l(22, 'MacBook Air M1', 98000, 'Laptopovi', 'Odlično stanje', 'Novi Sad', 'Teodora',
        '8GB RAM, 256GB, 120 ciklusa baterije, uz punjač.'),
    _l(23, 'HP Pavilion 15', 54000, 'Laptopovi', 'Dobro stanje', 'Niš', 'Pavle',
        'Ryzen 5, 16GB RAM, 512GB SSD, idealan za fakultet.'),
    _l(24, 'Dell XPS 13 (2019)', 61000, 'Laptopovi', 'Odlično stanje', 'Beograd', 'Miloš',
        'i7, 16GB RAM, 512GB SSD, ekran bez oštećenja.'),
    _l(25, 'ASUS TUF Gaming F15', 89000, 'Laptopovi', 'Kao novo', 'Subotica', 'Andrej',
        'RTX 3050, i5, 16GB RAM, još važi garancija.'),

    // Satovi
    _l(26, 'Casio G-Shock GA-2100', 12000, 'Satovi', 'Odlično stanje', 'Novi Sad', 'Dušan',
        'Otporan na udarce i vodu, sa originalnom kutijom.'),
    _l(27, 'Garmin Forerunner 245', 22000, 'Satovi', 'Dobro stanje', 'Beograd', 'Marija',
        'GPS sat za trčanje, ispravan, sa punjačem.'),
    _l(28, 'Apple Watch SE 2', 29000, 'Satovi', 'Kao novo', 'Niš', 'Lazar',
        '40mm, korišćen mesec dana, sa dve narukvice.'),
    _l(29, 'Seiko 5 Sports', 26000, 'Satovi', 'Odlično stanje', 'Beograd', 'Vladimir',
        'Automatski mehanizam, čelična narukvica.'),
    _l(30, 'Xiaomi Mi Band 7', 3500, 'Satovi', 'Dobro stanje', 'Kragujevac', 'Nina',
        'Fitnes narukvica sa AMOLED ekranom, bez ogrebotina.'),
  ];
}