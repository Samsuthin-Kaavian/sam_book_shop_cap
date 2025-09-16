using {sam_book_shop as my} from '../db/schema';

@path: '/Z_Book_SRV'
service Z_Book_SRV {
    entity Book as projection on my.Book limit 10;
    entity Author as projection on my.Author;
    entity Genre as projection on my.Genre;
}