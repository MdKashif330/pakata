include ApplicationHelper

admin = Role.first_or_create(name: 'vendor')
super_admin = Role.first_or_create(name: 'superadmin')
store = Store.first_or_create(name: business_name)
email = 'admin@democommerce.com'

if User.where(email: email).empty?
    user = User.create(
        email: email,
        name: 'superadmin',
        password: '12345678',
        password_confirmation: '12345678',
        store: store,
        verified: true
    )
    user.roles << super_admin
end

# Men Category
Men = Admin::Category.find_or_create_by(name: "Men")
##
MenClothing = Men.children.find_or_create_by(name: "Clothing")
###
MenTraditionalClothing = MenClothing.children.find_or_create_by(name: "Traditional Clothing")
MenWinterColothing = MenClothing.children.find_or_create_by(name: "Winter Colothing")
MenInnerwear = MenClothing.children.find_or_create_by(name: "Innerwear / Sleepwear")

##
MenShoes = Men.children.find_or_create_by(name: "Shoes")
###
MenSandals = MenShoes.children.find_or_create_by(name: "Sandals / Slippers")
MenFormalShoes = MenShoes.children.find_or_create_by(name: "Formal Shoes")
MenCasualShoes = MenShoes.children.find_or_create_by(name: "Casual Shoes")
MenSneakers = MenShoes.children.find_or_create_by(name: "Sneakers")
MenBoots = MenShoes.children.find_or_create_by(name: "Boots")
MenShoeCare = MenShoes.children.find_or_create_by(name: "Shoe Care")
MenSportShoes = MenShoes.children.find_or_create_by(name: "Sports Shoes")

##
MenWatches = Men.children.find_or_create_by(name: "Watchs")
###
MenSmartWatches = MenWatches.children.find_or_create_by(name: "Smart Watches")
MenDigital = MenWatches.children.find_or_create_by(name: "Digital")
MenChronographic = MenWatches.children.find_or_create_by(name: "Chronographic")
MenAnalog = MenWatches.children.find_or_create_by(name: "Analog / Historical")

##
MenAccessories = Men.children.find_or_create_by(name: "Accessories")
###
MenBelts = MenAccessories.children.find_or_create_by(name: "Belts / Bags / Purses")
MenCaps = MenAccessories.children.find_or_create_by(name: "Caps / Gloves / Hats")
MenWallets = MenAccessories.children.find_or_create_by(name: "Wallets / Cardholders")
MenBags = MenAccessories.children.find_or_create_by(name: "Bags")

##
MenJewellery = Men.children.find_or_create_by(name: "Jewellery")
MenSunglasses = Men.children.find_or_create_by(name: "Sunglasses & Accessories")


# Women Category
Women = Admin::Category.find_or_create_by(name: "Women")
##
WomenIslamicClothes = Women.children.find_or_create_by(name: "Islamic Clothes")
###
WomenScarfs = WomenIslamicClothes.children.find_or_create_by(name: "Scarfs")
WomenAbayas = WomenIslamicClothes.children.find_or_create_by(name: "Abayas")

##
WomenClothing = Women.children.find_or_create_by(name: "Clothing")
###
WomenTraditionalClothing = WomenClothing.children.find_or_create_by(name: "Traditional Clothing")
WomenWinterColothing = WomenClothing.children.find_or_create_by(name: "Winter Colothing")
WomenInnerwear = WomenClothing.children.find_or_create_by(name: "Innerwear / Sleepwear")
WomenShawls = WomenClothing.children.find_or_create_by(name: "Shawls")

##
WomenShoes = Women.children.find_or_create_by(name: "Shoes")
###
WomenHeels = WomenShoes.children.find_or_create_by(name: "Heels")
WomenSandals = WomenShoes.children.find_or_create_by(name: "Flats / Sandals")
WomenSportsShoes = WomenShoes.children.find_or_create_by(name: "Sports Shoes")
WomenBoots = WomenShoes.children.find_or_create_by(name: "Boots")

##
WomenWatches = Women.children.find_or_create_by(name: "Watchs")
###
WomenSmartWatches = WomenWatches.children.find_or_create_by(name: "Smart Watches")
WomenDigital = WomenWatches.children.find_or_create_by(name: "Digital")
WomenChronographic = WomenWatches.children.find_or_create_by(name: "Chronographic")
WomenAnalog = WomenWatches.children.find_or_create_by(name: "Analog / Historical")

##
WomenAccessories = Women.children.find_or_create_by(name: "Accessories")
###
WomenBags = WomenAccessories.children.find_or_create_by(name: "Bags")
WomenBrooches = WomenAccessories.children.find_or_create_by(name: "Brooches")
WomenHats = WomenAccessories.children.find_or_create_by(name: "Hats / Caps / Gloves")
WomenBelts = WomenAccessories.children.find_or_create_by(name: "Belts / Wallets")

##
WomenJewellery = Women.children.find_or_create_by(name: "Jewellery")
###
WomenSets = WomenJewellery.children.find_or_create_by(name: "Sets")
WomenPendants = WomenJewellery.children.find_or_create_by(name: "Pendants")
WomenNecklace = WomenJewellery.children.find_or_create_by(name: "Necklace")
WomenEarRings = WomenJewellery.children.find_or_create_by(name: "Ear Rings")
WomenRings = WomenJewellery.children.find_or_create_by(name: "Rings")
WomenEarStuds = WomenJewellery.children.find_or_create_by(name: "Ear Studs")
WomenAnklets = WomenJewellery.children.find_or_create_by(name: "Anklets")
WomenBracelets = WomenJewellery.children.find_or_create_by(name: "Bracelets")
WomenBangles = WomenJewellery.children.find_or_create_by(name: "Bangles")
WomenNosePins = WomenJewellery.children.find_or_create_by(name: "Nose Pins")

##
WomenSunglasses = Women.children.find_or_create_by(name: "Sunglasses & Accessories")

# Computer Category
Computers = Admin::Category.find_or_create_by(name: "Computers")
##
VideoDevices = Computers.children.find_or_create_by(name: "Televisions & Video Devices")
Projectors = Computers.children.find_or_create_by(name: "Projectors")
DVD = Computers.children.find_or_create_by(name: "DVD / BluRay Players")
CarAudio = Computers.children.find_or_create_by(name: "Car Audio / GPS")
VideoAccessories = Computers.children.find_or_create_by(name: "Video Accessories")
SecurityCameras = Computers.children.find_or_create_by(name: "Security Cameras")
DigitalCameras = Computers.children.find_or_create_by(name: "Digital Cameras")
CameraAccessories = Computers.children.find_or_create_by(name: "Camera Accessories")

##
Computing = Computers.children.find_or_create_by(name: "Computing")
###
Desktops = Computing.children.find_or_create_by(name: "Desktops / Monitors")
Laptops = Computing.children.find_or_create_by(name: "Laptops")
Printers = Computing.children.find_or_create_by(name: "Printers / Scanners")
StorageDevices = Computing.children.find_or_create_by(name: "Storage Devices / Accessories")
GamingPC = Computing.children.find_or_create_by(name: "Gaming PC / Peripherals")
Networking = Computing.children.find_or_create_by(name: "Networking")

##
VideoGames = Computers.children.find_or_create_by(name: "Video Games")
###
SVideoGames = VideoGames.children.find_or_create_by(name: "Video Games")
Consoles = VideoGames.children.find_or_create_by(name: "Consoles")
BoardGames = VideoGames.children.find_or_create_by(name: "Board & Card Games")
GamingAccessories = VideoGames.children.find_or_create_by(name: "Gaming Accessories")

# Electronics Category
Electronics = Admin::Category.find_or_create_by(name: "Electronics")
##
MobilePhones = Electronics.children.find_or_create_by(name: "Mobile Phones")
Tablets = Electronics.children.find_or_create_by(name: "Tablets")
LandLinesSets = Electronics.children.find_or_create_by(name: "LandLines Sets")
PhoneTabletAccessories = Electronics.children.find_or_create_by(name: "Phone & Tablet Accessories")
AccessControl = Electronics.children.find_or_create_by(name: "Access Control")
AttendanceDevices = Electronics.children.find_or_create_by(name: "Attendance Devices")
SecurityProducts = Electronics.children.find_or_create_by(name: "Security Products")

##
FireFightingEquipment = Electronics.children.find_or_create_by(name: "Fire Fighting Equipment")
###
FireAlarmSystem = FireFightingEquipment.children.find_or_create_by(name: "Fire Alarm System")
FireBuilding = FireFightingEquipment.children.find_or_create_by(name: "Fire Building Equipment")


#  Lift Style Category
LiftStyle = Admin::Category.find_or_create_by(name: " Lift Style")
##
Generators = LiftStyle.children.find_or_create_by(name: "Generators / Power Suppliers")
WashersDryers = LiftStyle.children.find_or_create_by(name: "Washers / Dryers")
Refrigerators = LiftStyle.children.find_or_create_by(name: "Refrigerators / Freezers")
Dishwashers = LiftStyle.children.find_or_create_by(name: "Dishwashers")

##
HeatingItems = LiftStyle.children.find_or_create_by(name: "Heating Items")
###
Gysers = HeatingItems.children.find_or_create_by(name: "Gysers")
RoomHeaters = HeatingItems.children.find_or_create_by(name: "Room Heaters")

##
KitchenAppliances = LiftStyle.children.find_or_create_by(name: "Kitchen Appliances")
###
VacuumsFloorCare = KitchenAppliances.children.find_or_create_by(name: "Vacuums & Floor Care")
ACAppliances = KitchenAppliances.children.find_or_create_by(name: "AC Cooling & Air Appliances")
PersonalCare = KitchenAppliances.children.find_or_create_by(name: "Personal Care Appliances")
Bath = KitchenAppliances.children.find_or_create_by(name: "Bath")
Bedding = KitchenAppliances.children.find_or_create_by(name: "Bedding")
Decoration = KitchenAppliances.children.find_or_create_by(name: "Decoration")
Furniture = KitchenAppliances.children.find_or_create_by(name: "Furniture")


#  Sports Category
Sports = Admin::Category.find_or_create_by(name: " Sports")
##
TeamSports = Sports.children.find_or_create_by(name: "Team Sports")
RacketSports = Sports.children.find_or_create_by(name: "Racket Sports")
SportsClothing = Sports.children.find_or_create_by(name: "Shoes / Clothing")
ExerciseFitness = Sports.children.find_or_create_by(name: "Exercise / Fitness")
OutdoorActivities = Sports.children.find_or_create_by(name: "Outdoor Activities")
SportsAccessories = Sports.children.find_or_create_by(name: "Sports Bags / Accessories")
IndoorGames = Sports.children.find_or_create_by(name: "Indoor Games")
OutdoorGames = Sports.children.find_or_create_by(name: "Outdoor Games")
Travelling = Sports.children.find_or_create_by(name: "Travelling - Tourisum")
SportsSuppliments = Sports.children.find_or_create_by(name: "Sports Nutrition & Suppliments")

##
KidsToys = Sports.children.find_or_create_by(name: "Kids & Toys")
###
KidsWatchs = KidsToys.children.find_or_create_by(name: "Kids Watches")
KidsAndToys = KidsToys.children.find_or_create_by(name: "Kids Toys")


# Books Category
Books = Admin::Category.find_or_create_by(name: "Books")
##
SchoolBooks = Books.children.find_or_create_by(name: "School Books / Essentials")
###
SchoolAndBooks = SchoolBooks.children.find_or_create_by(name: "School Books")
SchoolBags = SchoolBooks.children.find_or_create_by(name: "School Bags")
SchoolShoes = SchoolBooks.children.find_or_create_by(name: "School Shoes")
WaterBottles = SchoolBooks.children.find_or_create_by(name: "Water Bottles")
Uniforms = SchoolBooks.children.find_or_create_by(name: "Uniforms")
MiscItems = SchoolBooks.children.find_or_create_by(name: "Misc. Items")

##
BooksMagazines = Books.children.find_or_create_by(name: "Books / Magazines")
###
History = BooksMagazines.children.find_or_create_by(name: "History")
Politics = BooksMagazines.children.find_or_create_by(name: "Politics")
Science = BooksMagazines.children.find_or_create_by(name: "Science")
Religion = BooksMagazines.children.find_or_create_by(name: "Religion")
Fictions = BooksMagazines.children.find_or_create_by(name: "Fictions")
Novels = BooksMagazines.children.find_or_create_by(name: "Novels")
Poetry = BooksMagazines.children.find_or_create_by(name: "Poetry")
CuriculumBooks = BooksMagazines.children.find_or_create_by(name: "Curiculum Books")

##
EBooks = Books.children.find_or_create_by(name: "E-Books")
###
EHistory = EBooks.children.find_or_create_by(name: "History")
EPolitics = EBooks.children.find_or_create_by(name: "Politics")
EScience = EBooks.children.find_or_create_by(name: "Science")
EReligion = EBooks.children.find_or_create_by(name: "Religion")
EFictions = EBooks.children.find_or_create_by(name: "Fictions")
ENovels = EBooks.children.find_or_create_by(name: "Novels")
EPoetry = EBooks.children.find_or_create_by(name: "Poetry")
ECuriculumBooks = EBooks.children.find_or_create_by(name: "Curiculum Books")

##
Stationery = Books.children.find_or_create_by(name: "Stationery & Crafts")
###
Pens = Stationery.children.find_or_create_by(name: "Pens")
Papers = Stationery.children.find_or_create_by(name: "Papers")
Registers = Stationery.children.find_or_create_by(name: "Registers")
NoteBooks = Stationery.children.find_or_create_by(name: "Note Books")
Pencils = Stationery.children.find_or_create_by(name: "Pencils")
GeomatryBoxes = Stationery.children.find_or_create_by(name: "Geomatry Boxes")
Others = Stationery.children.find_or_create_by(name: "Others")

# Food & Health Category
FoodHealth = Admin::Category.find_or_create_by(name: "Food & Health")
##
HealthBeauty = FoodHealth.children.find_or_create_by(name: "Health & Beauty")
###
BathBody = HealthBeauty.children.find_or_create_by(name: "Bath & Body")
BeautyHealthCare = HealthBeauty.children.find_or_create_by(name: "Beauty & Health Care")
Fragrances = HealthBeauty.children.find_or_create_by(name: "Fragrances")
HairCare = HealthBeauty.children.find_or_create_by(name: "Hair Care")
SkinCare = HealthBeauty.children.find_or_create_by(name: "Skin Care")

##
Medicines = FoodHealth.children.find_or_create_by(name: "Medicine(s)")
###
Masks = Medicines.children.find_or_create_by(name: "Masks")
BGloves = Medicines.children.find_or_create_by(name: "Gloves")
Devices = Medicines.children.find_or_create_by(name: "Devices")
Medicine = Medicines.children.find_or_create_by(name: "Medicines")


# Donation Category
Donation = Admin::Category.find_or_create_by(name: "Donation")
##
Charity = Donation.children.find_or_create_by(name: "Charity")
Sadqa = Donation.children.find_or_create_by(name: "Sadqa")
SacrificeQurbani = Donation.children.find_or_create_by(name: "Sacrifices / Qurbani")
Zakat = Donation.children.find_or_create_by(name: "Zakat")
WeddingDonations = Donation.children.find_or_create_by(name: "Wedding Donations")
