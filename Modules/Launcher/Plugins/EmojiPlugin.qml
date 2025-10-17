import QtQuick
import Quickshell
import qs.Commons
import qs.Services

Item {
  id: root
  
  property var launcher: null
  property string name: I18n.tr("plugins.emoji")
  
  // Comprehensive emoji database with categories
  property var emojiDatabase: [
    // Face emojis
    { name: "Grinning Face", emoji: "😀", keywords: ["grin", "smile", "happy", "face"], category: "Faces" },
    { name: "Beaming Face with Smiling Eyes", emoji: "😄", keywords: ["beam", "smile", "happy", "face"], category: "Faces" },
    { name: "Rolling on the Floor Laughing", emoji: "🤣", keywords: ["rofl", "laugh", "floor", "face"], category: "Faces" },
    { name: "Face with Tears of Joy", emoji: "😂", keywords: ["laugh", "joy", "tears", "face"], category: "Faces" },
    { name: "Slightly Smiling Face", emoji: "🙂", keywords: ["smile", "slight", "face"], category: "Faces" },
    { name: "Winking Face", emoji: "😉", keywords: ["wink", "flirt", "face"], category: "Faces" },
    { name: "Smiling Face with Smiling Eyes", emoji: "😊", keywords: ["smile", "blush", "happy", "face"], category: "Faces" },
    { name: "Smiling Face with Halo", emoji: "😇", keywords: ["angel", "halo", "innocent", "face"], category: "Faces" },
    { name: "Smiling Face with Hearts", emoji: "🥰", keywords: ["love", "hearts", "smile", "face"], category: "Faces" },
    { name: "Smiling Face with Tear", emoji: "🥲", keywords: ["tear", "happy", "moved", "face"], category: "Faces" },
    { name: "Relieved Face", emoji: "😌", keywords: ["relieved", "relax", "face"], category: "Faces" },
    { name: "Smiling Face with Sunglasses", emoji: "😎", keywords: ["cool", "sunglasses", "face"], category: "Faces" },
    { name: "Smirking Face", emoji: "😏", keywords: ["smirk", "smug", "face"], category: "Faces" },
    { name: "Neutral Face", emoji: "😐", keywords: ["neutral", "meh", "face"], category: "Faces" },
    { name: "Expressionless Face", emoji: "😑", keywords: ["expressionless", "blank", "face"], category: "Faces" },
    { name: "Face Without Mouth", emoji: "😶", keywords: ["silent", "mouthless", "face"], category: "Faces" },
    { name: "Face with Monocle", emoji: "🧐", keywords: ["monocle", "investigate", "face"], category: "Faces" },
    { name: "Confused Face", emoji: "😕", keywords: ["confused", "puzzled", "face"], category: "Faces" },
    { name: "Upside-Down Face", emoji: "🙃", keywords: ["upside", "silly", "face"], category: "Faces" },
    { name: "Thinking Face", emoji: "🤔", keywords: ["think", "ponder", "face"], category: "Faces" },
    { name: "Zany Face", emoji: "🤪", keywords: ["crazy", "zany", "face"], category: "Faces" },
    { name: "Shushing Face", emoji: "🤫", keywords: ["shush", "quiet", "face"], category: "Faces" },
    { name: "Exploding Head", emoji: "🤯", keywords: ["mind", "blown", "exploding"], category: "Faces" },
    { name: "Hot Face", emoji: "🥵", keywords: ["hot", "sweating", "face"], category: "Faces" },
    { name: "Cold Face", emoji: "🥶", keywords: ["cold", "freezing", "face"], category: "Faces" },
    { name: "Nauseated Face", emoji: "🤢", keywords: ["sick", "nausea", "face"], category: "Faces" },
    { name: "Face Vomiting", emoji: "🤮", keywords: ["vomit", "sick", "face"], category: "Faces" },
    { name: "Sneezing Face", emoji: "🤧", keywords: ["sneeze", "allergy", "face"], category: "Faces" },
    { name: "Yawning Face", emoji: "🥱", keywords: ["yawn", "tired", "sleepy"], category: "Faces" },
    { name: "Crying Face", emoji: "😢", keywords: ["cry", "sad", "tears", "face"], category: "Faces" },
    { name: "Loudly Crying Face", emoji: "😭", keywords: ["cry", "loud", "tears", "face"], category: "Faces" },
    { name: "Face Screaming in Fear", emoji: "😱", keywords: ["scream", "fear", "scared", "face"], category: "Faces" },
    { name: "Confounded Face", emoji: "😖", keywords: ["confused", "frustrated", "face"], category: "Faces" },
    { name: "Persevering Face", emoji: "😣", keywords: ["struggle", "persevere", "face"], category: "Faces" },
    { name: "Disappointed Face", emoji: "😞", keywords: ["disappointed", "sad", "face"], category: "Faces" },
    { name: "Downcast Face with Sweat", emoji: "😓", keywords: ["sweat", "sad", "face"], category: "Faces" },
    { name: "Pleading Face", emoji: "🥺", keywords: ["plead", "puppy", "eyes", "face"], category: "Faces" },
    { name: "Disappointed but Relieved Face", emoji: "😥", keywords: ["disappointed", "relieved", "face"], category: "Faces" },
    { name: "Frowning Face", emoji: "😦", keywords: ["frown", "worry", "face"], category: "Faces" },
    { name: "Anguished Face", emoji: "😧", keywords: ["anguished", "pain", "face"], category: "Faces" },
    { name: "Fearful Face", emoji: "😨", keywords: ["fear", "scared", "face"], category: "Faces" },
    { name: "Weary Face", emoji: "😩", keywords: ["weary", "tired", "face"], category: "Faces" },
    { name: "Sleepy Face", emoji: "😪", keywords: ["sleepy", "tired", "face"], category: "Faces" },
    { name: "Tired Face", emoji: "😫", keywords: ["tired", "exhausted", "face"], category: "Faces" },
    { name: "Grimacing Face", emoji: "😬", keywords: ["grimace", "nervous", "face"], category: "Faces" },
    { name: "Face with Steam From Nose", emoji: "😤", keywords: ["angry", "steam", "nose", "face"], category: "Faces" },
    { name: "Enraged Face", emoji: "😡", keywords: ["enraged", "angry", "face"], category: "Faces" },
    { name: "Red Face", emoji: "😳", keywords: ["red", "embarrassed", "blush", "face"], category: "Faces" },
    { name: "Woozy Face", emoji: "🥴", keywords: ["woozy", "drunk", "dizzy", "face"], category: "Faces" },
    { name: "Worried Face", emoji: "😟", keywords: ["worried", "concerned", "face"], category: "Faces" },
    { name: "Angry Face", emoji: "😠", keywords: ["angry", "mad", "face"], category: "Faces" },
    { name: "Hushed Face", emoji: "😯", keywords: ["hushed", "surprised", "face"], category: "Faces" },
    { name: "Astonished Face", emoji: "😲", keywords: ["astonished", "surprised", "face"], category: "Faces" },
    { name: "Sleeping Face", emoji: "😴", keywords: ["sleeping", "asleep", "face"], category: "Faces" },
    { name: "Drooling Face", emoji: "🤤", keywords: ["drool", "hungry", "face"], category: "Faces" },
    
    // Heart emojis
    { name: "Red Heart", emoji: "❤️", keywords: ["love", "heart", "red", "romance", "like", "favorite", "care"], category: "Hearts" },
    { name: "Orange Heart", emoji: "🧡", keywords: ["love", "heart", "orange", "friendship", "autumn"], category: "Hearts" },
    { name: "Yellow Heart", emoji: "💛", keywords: ["love", "heart", "yellow", "friendship", "happy", "sun"], category: "Hearts" },
    { name: "Green Heart", emoji: "💚", keywords: ["love", "heart", "green", "nature", "envy", "earth"], category: "Hearts" },
    { name: "Blue Heart", emoji: "💙", keywords: ["love", "heart", "blue", "trust", "sad", "ocean"], category: "Hearts" },
    { name: "Purple Heart", emoji: "💜", keywords: ["love", "heart", "purple", "royal", "magic"], category: "Hearts" },
    { name: "Brown Heart", emoji: "🤎", keywords: ["love", "heart", "brown"], category: "Hearts" },
    { name: "Black Heart", emoji: "🖤", keywords: ["love", "heart", "black", "dark"], category: "Hearts" },
    { name: "White Heart", emoji: "🤍", keywords: ["love", "heart", "white", "pure"], category: "Hearts" },
    { name: "Broken Heart", emoji: "💔", keywords: ["breakup", "heartbreak", "sad"], category: "Hearts" },
    { name: "Two Hearts", emoji: "💕", keywords: ["love", "hearts", "couple"], category: "Hearts" },
    { name: "Sparkling Heart", emoji: "💖", keywords: ["sparkle", "love", "heart"], category: "Hearts" },
    { name: "Growing Heart", emoji: "💗", keywords: ["grow", "love", "heart"], category: "Hearts" },
    { name: "Beating Heart", emoji: "💓", keywords: ["beat", "pulse", "love", "heart"], category: "Hearts" },
    { name: "Revolving Hearts", emoji: "💞", keywords: ["revolve", "love", "hearts"], category: "Hearts" },
    
    // Hand gestures
    { name: "Thumbs Up", emoji: "👍", keywords: ["thumbs", "up", "good", "ok", "yes"], category: "Hands" },
    { name: "Thumbs Down", emoji: "👎", keywords: ["thumbs", "down", "bad", "no"], category: "Hands" },
    { name: "Raised Fist", emoji: "✊", keywords: ["fist", "power", "strength"], category: "Hands" },
    { name: "Victory Hand", emoji: "✌️", keywords: ["victory", "peace", "v"], category: "Hands" },
    { name: "Crossed Fingers", emoji: "🤞", keywords: ["fingers", "crossed", "luck", "hope"], category: "Hands" },
    { name: "OK Hand", emoji: "👌", keywords: ["ok", "perfect", "yes"], category: "Hands" },
    { name: "Waving Hand", emoji: "👋", keywords: ["wave", "hello", "goodbye", "hi"], category: "Hands" },
    { name: "Raised Hand", emoji: "✋", keywords: ["hand", "stop", "raise"], category: "Hands" },
    { name: "Clapping Hands", emoji: "👏", keywords: ["clap", "applause", "bravo"], category: "Hands" },
    { name: "Open Hands", emoji: "👐", keywords: ["open", "hands", "hug"], category: "Hands" },
    { name: "Handshake", emoji: "🤝", keywords: ["handshake", "agreement", "deal"], category: "Hands" },
    { name: "Heart Hands", emoji: "🫶", keywords: ["heart", "hands", "love"], category: "Hands" },
    
    // Animals
    { name: "Dog Face", emoji: "🐶", keywords: ["dog", "puppy", "pet"], category: "Animals" },
    { name: "Cat Face", emoji: "🐱", keywords: ["cat", "kitten", "pet"], category: "Animals" },
    { name: "Mouse Face", emoji: "🐭", keywords: ["mouse", "rodent"], category: "Animals" },
    { name: "Hamster Face", emoji: "🐹", keywords: ["hamster", "pet", "rodent"], category: "Animals" },
    { name: "Rabbit Face", emoji: "🐰", keywords: ["rabbit", "bunny", "pet"], category: "Animals" },
    { name: "Fox Face", emoji: "🦊", keywords: ["fox", "clever"], category: "Animals" },
    { name: "Bear Face", emoji: "🐻", keywords: ["bear", "teddy", "wild"], category: "Animals" },
    { name: "Panda Face", emoji: "🐼", keywords: ["panda", "bamboo", "cute"], category: "Animals" },
    { name: "Koala Face", emoji: "🐨", keywords: ["koala", "australia", "cute"], category: "Animals" },
    { name: "Tiger Face", emoji: "🐯", keywords: ["tiger", "stripes", "wild"], category: "Animals" },
    { name: "Lion Face", emoji: "🦁", keywords: ["lion", "king", "wild"], category: "Animals" },
    { name: "Cow Face", emoji: "🐮", keywords: ["cow", "moo", "farm"], category: "Animals" },
    { name: "Pig Face", emoji: "🐷", keywords: ["pig", "oink", "farm"], category: "Animals" },
    { name: "Frog Face", emoji: "🐸", keywords: ["frog", "ribbit", "amphibian"], category: "Animals" },
    { name: "Monkey Face", emoji: "🐵", keywords: ["monkey", "banana", "primate"], category: "Animals" },
    { name: "Chicken", emoji: "🐔", keywords: ["chicken", "bird", "farm"], category: "Animals" },
    { name: "Penguin", emoji: "🐧", keywords: ["penguin", "antarctica", "bird"], category: "Animals" },
    { name: "Bird", emoji: "🐦", keywords: ["bird", "tweet", "flying"], category: "Animals" },
    { name: "Baby Chick", emoji: "🐤", keywords: ["chick", "baby", "bird"], category: "Animals" },
    
    // Food & Drink
    { name: "Red Apple", emoji: "🍎", keywords: ["apple", "fruit", "red"], category: "Food" },
    { name: "Green Apple", emoji: "🍏", keywords: ["apple", "fruit", "green"], category: "Food" },
    { name: "Pear", emoji: "🍐", keywords: ["pear", "fruit"], category: "Food" },
    { name: "Peach", emoji: "🍑", keywords: ["peach", "fruit"], category: "Food" },
    { name: "Lemon", emoji: "🍋", keywords: ["lemon", "citrus", "fruit"], category: "Food" },
    { name: "Banana", emoji: "🍌", keywords: ["banana", "fruit", "yellow"], category: "Food" },
    { name: "Watermelon", emoji: "🍉", keywords: ["watermelon", "fruit", "summer"], category: "Food" },
    { name: "Grapes", emoji: "🍇", keywords: ["grapes", "fruit", "wine"], category: "Food" },
    { name: "Strawberry", emoji: "🍓", keywords: ["strawberry", "fruit", "berry"], category: "Food" },
    { name: "Pizza", emoji: "🍕", keywords: ["pizza", "italian", "food", "slice", "cheese", "pepperoni"], category: "Food" },
    { name: "Hamburger", emoji: "🍔", keywords: ["burger", "hamburger", "fastfood", "beef", "cheese", "bun"], category: "Food" },
    { name: "French Fries", emoji: "🍟", keywords: ["fries", "potato", "fastfood", "chips", "side"], category: "Food" },
    { name: "Hot Dog", emoji: "🌭", keywords: ["hotdog", "sausage", "fastfood"], category: "Food" },
    { name: "Taco", emoji: "🌮", keywords: ["taco", "mexican", "food"], category: "Food" },
    { name: "Donut", emoji: "🍩", keywords: ["donut", "doughnut", "sweet"], category: "Food" },
    { name: "Cookie", emoji: "🍪", keywords: ["cookie", "sweet", "biscuit"], category: "Food" },
    { name: "Chocolate Bar", emoji: "🍫", keywords: ["chocolate", "sweet", "candy"], category: "Food" },
    { name: "Coffee", emoji: "☕", keywords: ["coffee", "caffeine", "drink"], category: "Food" },
    { name: "Tea", emoji: "🍵", keywords: ["tea", "drink", "beverage"], category: "Food" },
    { name: "Beer", emoji: "🍺", keywords: ["beer", "alcohol", "drink"], category: "Food" },
    { name: "Cocktail", emoji: "🍸", keywords: ["cocktail", "alcohol", "drink"], category: "Food" },
    
    // Symbols
    { name: "Check Mark", emoji: "✅", keywords: ["check", "mark", "yes", "correct", "ok"], category: "Symbols" },
    { name: "Cross Mark", emoji: "❌", keywords: ["cross", "mark", "no", "wrong", "cancel"], category: "Symbols" },
    { name: "Plus Sign", emoji: "➕", keywords: ["plus", "add", "math"], category: "Symbols" },
    { name: "Minus Sign", emoji: "➖", keywords: ["minus", "subtract", "math"], category: "Symbols" },
    { name: "Sparkles", emoji: "✨", keywords: ["sparkles", "magic", "shine", "glitter"], category: "Symbols" },
    { name: "Hundred Points", emoji: "💯", keywords: ["hundred", "points", "100", "perfect"], category: "Symbols" },
    { name: "Fire", emoji: "🔥", keywords: ["fire", "hot", "flame", "burn", "lit"], category: "Symbols" },
    { name: "Collision", emoji: "💥", keywords: ["collision", "explosion", "boom", "explode"], category: "Symbols" },
    { name: "Dizzy", emoji: "💫", keywords: ["dizzy", "star", "spin"], category: "Symbols" },
    { name: "Sweat Droplets", emoji: "💦", keywords: ["sweat", "droplets", "water"], category: "Symbols" },
    { name: "Dash Symbol", emoji: "💨", keywords: ["dash", "wind", "fast", "speed"], category: "Symbols" },
    { name: "Speech Balloon", emoji: "💬", keywords: ["speech", "balloon", "talk", "chat", "message"], category: "Symbols" },
    { name: "Thought Balloon", emoji: "💭", keywords: ["thought", "balloon", "think", "idea", "bubble"], category: "Symbols" },
    { name: "Rocket", emoji: "🚀", keywords: ["rocket", "space", "launch", "fast", "awesome", "startup", "space"], category: "Symbols" },
    { name: "Light Bulb", emoji: "💡", keywords: ["light", "bulb", "idea", "bright", "innovation"], category: "Symbols" },
    { name: "Warning", emoji: "⚠️", keywords: ["warning", "alert", "caution", "warning"], category: "Symbols" },
    { name: "Information", emoji: "ℹ️", keywords: ["info", "information", "info", "details"], category: "Symbols" },
    { name: "Key", emoji: "🔑", keywords: ["key", "lock", "security", "password", "unlock"], category: "Symbols" },
    { name: "Lock", emoji: "🔒", keywords: ["lock", "secure", "locked", "privacy"], category: "Symbols" },
    { name: "Unlock", emoji: "🔓", keywords: ["unlock", "open", "unlocked", "access"], category: "Symbols" },
    { name: "Bell", emoji: "🔔", keywords: ["bell", "notification", "alert", "sound"], category: "Symbols" },
    { name: "Bell with Slash", emoji: "🔕", keywords: ["bell", "silent", "mute", "quiet"], category: "Symbols" },
    { name: "Bookmark", emoji: "🔖", keywords: ["bookmark", "save", "mark", "favorite"], category: "Symbols" },
    { name: "Link", emoji: "🔗", keywords: ["link", "chain", "connect", "url"], category: "Symbols" },
    { name: "Paperclip", emoji: "📎", keywords: ["paperclip", "clip", "attach", "file"], category: "Symbols" },
    { name: "Straight Ruler", emoji: "📏", keywords: ["ruler", "measure", "length", "cm"], category: "Symbols" },
    { name: "Triangular Ruler", emoji: "📐", keywords: ["ruler", "triangle", "angle", "measure"], category: "Symbols" },
    { name: "Scissors", emoji: "✂️", keywords: ["scissors", "cut", "snip", "trim"], category: "Symbols" },
    { name: "Pushpin", emoji: "📌", keywords: ["pushpin", "pin", "note", "reminder"], category: "Symbols" },
    { name: "Round Pushpin", emoji: "📍", keywords: ["pushpin", "location", "pin", "map", "gps"], category: "Symbols" },
    { name: "Triple Loop", emoji: "⌛", keywords: ["hourglass", "time", "wait", "loading"], category: "Symbols" },
    { name: "Hourglass Done", emoji: "⏳", keywords: ["hourglass", "time", "loading", "progress"], category: "Symbols" },
    { name: "Watch", emoji: "⌚", keywords: ["watch", "time", "clock", "wear"], category: "Symbols" },
    { name: "Alarm Clock", emoji: "⏰", keywords: ["alarm", "clock", "time", "wake"], category: "Symbols" },
    { name: "Stopwatch", emoji: "⏱️", keywords: ["stopwatch", "timer", "time", "stop"], category: "Symbols" },
    { name: "Timer Clock", emoji: "⏲️", keywords: ["timer", "clock", "time", "countdown"], category: "Symbols" },
    { name: "Mantelpiece Clock", emoji: "🕰️", keywords: ["clock", "time", "mantel", "decoration"], category: "Symbols" },
    { name: "Mobile Phone", emoji: "📱", keywords: ["phone", "mobile", "cell", "smartphone"], category: "Symbols" },
    { name: "Telephone", emoji: "☎️", keywords: ["telephone", "phone", "call", "landline"], category: "Symbols" },
    { name: "Phone Receiver", emoji: "📞", keywords: ["phone", "receiver", "call", "telephone"], category: "Symbols" },
    { name: "Pager", emoji: "📟", keywords: ["pager", "beeper", "message", "old"], category: "Symbols" },
    { name: "Fax Machine", emoji: "📠", keywords: ["fax", "machine", "document", "old"], category: "Symbols" },
    { name: "Battery", emoji: "🔋", keywords: ["battery", "power", "charge", "electricity"], category: "Symbols" },
    { name: "Low Battery", emoji: "🔌", keywords: ["battery", "low", "power", "plug"], category: "Symbols" },
    { name: "Electric Plug", emoji: "🔌", keywords: ["plug", "electric", "power", "outlet"], category: "Symbols" }
  ]
  
  function handleCommand(query) {
    return query.startsWith(">emoji") || query.startsWith(":")
  }
  
  function commands() {
    return [{
      "name": ">emoji",
      "description": I18n.tr("plugins.emoji-description") || "Search and insert emojis",
      "icon": "face-smile",
      "isImage": false,
      "onActivate": function () {
        launcher.setSearchText(">emoji ")
      }
    }]
  }
  
  function getResults(query) {
    let searchTerm = ""
    
    if (query.startsWith(">emoji")) {
      searchTerm = query.slice(6).trim()
    } else if (query.startsWith(":")) {
      searchTerm = query.slice(1).trim()
    } else {
      return []
    }
    
    if (!searchTerm) {
      // Show popular emojis when no search term
      const popularEmojis = ["😀", "😂", "❤️", "👍", "🔥", "🎉", "🤔", "👏", "🥰", "😍", "🤣", "✨", "💯", "🙏", "🎊", "🥳", "💖", "🤗", "😎", "👌"]
      return popularEmojis.map(emoji => ({
        "name": emoji,
        "description": "Popular emoji",
        "icon": "face-smile",
        "isImage": false,
        "onActivate": function () {
          ClipboardService.copyToClipboard(emoji)
          launcher.close()
        }
      }))
    }
    
    // Search emojis based on search term
    const searchLower = searchTerm.toLowerCase()
    const matchedEmojis = []
    
    emojiDatabase.forEach(emoji => {
      const nameMatch = emoji.name.toLowerCase().includes(searchLower)
      const keywordMatch = emoji.keywords.some(keyword => keyword.toLowerCase().includes(searchLower))
      const categoryMatch = emoji.category.toLowerCase().includes(searchLower)
      const emojiMatch = emoji.emoji.includes(searchTerm)
      
      if (nameMatch || keywordMatch || categoryMatch || emojiMatch) {
        let score = 0
        
        // Score matches for better sorting
        if (emojiMatch) score += 1000
        if (nameMatch && emoji.name.toLowerCase() === searchLower) score += 500
        if (keywordMatch && emoji.keywords.some(k => k.toLowerCase() === searchLower)) score += 400
        if (nameMatch && emoji.name.toLowerCase().startsWith(searchLower)) score += 300
        if (keywordMatch && emoji.keywords.some(k => k.toLowerCase().startsWith(searchLower))) score += 200
        if (categoryMatch) score += 50
        if (nameMatch) score += 10
        if (keywordMatch) score += 5
        
        matchedEmojis.push({
          emoji: emoji,
          score: score
        })
      }
    })
    
    // Sort by score (highest first)
    matchedEmojis.sort((a, b) => b.score - a.score)
    
    // Limit results to avoid overwhelming the user
    const limitedResults = matchedEmojis.slice(0, 20)
    
    if (limitedResults.length === 0) {
      return [{
        "name": "😕",
        "description": `No emojis found for "${searchTerm}"`,
        "icon": "face-smile",
        "isImage": false,
        "onActivate": function () {
          // Do nothing
        }
      }]
    }
    
    return limitedResults.map(item => ({
      "name": item.emoji.emoji,
      "description": `${item.emoji.name} • ${item.emoji.category}`,
      "icon": "face-smile",
      "isImage": false,
      "onActivate": function () {
        ClipboardService.copyToClipboard(item.emoji.emoji)
        launcher.close()
      }
    }))
  }
}