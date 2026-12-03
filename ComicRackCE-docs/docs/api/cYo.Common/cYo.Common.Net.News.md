[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Net.News`

- Types: 15 of 15 in the namespace

<a id="t-atom"></a>
### `Atom` - static class

- `public static String TrimEndLine(String text)`

<a id="t-feed"></a>
### `Atom.feed` - class

- `public new Atom.feed()`
- `public List<Atom.feedEntry> entries` (get/set)
- `public String id` (get/set)
- `public List<Atom.feedLink> links` (get/set)
- `public String title` (get/set)
- `public DateTime updated` (get/set)

<a id="t-feedentry"></a>
### `Atom.feedEntry` - class

- `public new Atom.feedEntry()`
- `public Atom.feedEntryAuthor author` (get/set)
- `public Atom.feedEntryContent content` (get/set)
- `public String id` (get/set)
- `public Atom.feedEntryLink link` (get/set)
- `public Atom.thumbnail thumbnail` (get/set)
- `public String title` (get/set)
- `public DateTime updated` (get/set)

<a id="t-feedentryauthor"></a>
### `Atom.feedEntryAuthor` - class

- `public new Atom.feedEntryAuthor()`
- `public String name` (get/set)
- `public String uri` (get/set)

<a id="t-feedentrycontent"></a>
### `Atom.feedEntryContent` - class

- `public new Atom.feedEntryContent()`
- `public String type` (get/set)
- `public String Value` (get/set)

<a id="t-feedentrylink"></a>
### `Atom.feedEntryLink` - class

- `public new Atom.feedEntryLink()`
- `public String href` (get/set)
- `public String rel` (get/set)
- `public String type` (get/set)

<a id="t-feedlink"></a>
### `Atom.feedLink` - class

- `public new Atom.feedLink()`
- `public String href` (get/set)
- `public String rel` (get/set)
- `public String type` (get/set)

<a id="t-thumbnail"></a>
### `Atom.thumbnail` - class

- `public new Atom.thumbnail()`
- `public Byte height` (get/set)
- `public String url` (get/set)
- `public Byte width` (get/set)

<a id="t-atomnewsfeed"></a>
### `AtomNewsFeed` - class : NewsFeed

- `public new AtomNewsFeed()`
- `protected virtual NewsChannelCollection ParseFeed(String xmlFeed)`

<a id="t-newschannel"></a>
### `NewsChannel` - class

- `public new NewsChannel()`
- `public String Description` (get/set)
- `public String Editor` (get/set)
- `public NewsChannelItemCollection Items` (get)
- `public String Link` (get/set)
- `public String Title` (get/set)

<a id="t-newschannelcollection"></a>
### `NewsChannelCollection` - class : List<NewsChannel>

- `public new NewsChannelCollection()`

<a id="t-newschannelitem"></a>
### `NewsChannelItem` - class

- `public new NewsChannelItem()`
- `public String Author` (get/set)
- `public String Category` (get/set)
- `public String Description` (get/set)
- `public String Guid` (get/set)
- `public String Link` (get/set)
- `public DateTime Published` (get/set)
- `public String Title` (get/set)

<a id="t-newschannelitemcollection"></a>
### `NewsChannelItemCollection` - class : List<NewsChannelItem>

- `public new NewsChannelItemCollection()`
- `public NewsChannelItem Item` (get)

<a id="t-newsfeed"></a>
### `NewsFeed` - abstract class

- `protected new NewsFeed()`
- `public NewsChannelCollection Channels` (get)
- `public String RawFeed` (get)
- `public static String LoadFeed(String url)`
- `protected abstract NewsChannelCollection ParseFeed(String xmlFeed)`
- `public Void ReadFeed(String feed)`

<a id="t-rssnewsfeed"></a>
### `RssNewsFeed` - class : NewsFeed

- `public new RssNewsFeed()`
- `protected virtual NewsChannelCollection ParseFeed(String xmlFeed)`
- `protected static NewsChannelItem ParseItem(XmlReader reader)`

---

[Back to the menu](../README.md)
