namespace sam_book_shop;

using { managed, Currency, sap.common.CodeList} from '@sap/cds/common';


entity Book : managed {
    key ID : Integer;
    title : localized String @assert.format : '/[A-Za-z]/' @mandatory;
    descr : localized String @assert.format : '/[A-Za-z]/';
    price : Price;
    currency : Currency;
    image : LargeBinary @Core.MediaType: 'image/*';

    genre : Association to Genre;
    author : Association to Author @mandatory;
}

entity Author : managed {
    key ID : Integer;
    name : String @assert.format : '/[A-Za-z]/' @mandatory;
    dateOfBirth : Date;
    dateOfDeath : Date;
    placeOfBirth : String @assert.format : '/[A-Za-z]/' @mandatory;
    placeOfDeath : String @assert.format : '/[A-Za-z]/' @mandatory;

    book : Association to many Book on book.author = $self;
}

/** Hierarchically organized Code List for Genres */
entity Genre : CodeList {
  key ID   : UUID;
  parent   : Association to Genre;
  children : Composition of many Genre on children.parent = $self;
}

type Price : Decimal(9,2);
