using System;
using System.Linq;
using System.Windows;
using library.Models;

namespace library.Windows;

public partial class BookEditWindow : Window
{
    private int? bookId;

    public BookEditWindow(int? id = null)
    {
        InitializeComponent();
        bookId = id;

        LoadGenres();

        if (bookId.HasValue)
            LoadBook();
    }

    private void LoadGenres()
    {
        LibraryDbContext context = new LibraryDbContext();
        GenreBox.ItemsSource = context.Genres.ToList();
    }

    private void LoadBook()
    {
        LibraryDbContext context = new LibraryDbContext();

        var book = context.Books.Find(bookId);

        if (book == null) return;

        TitleBox.Text = book.Title;
        AuthorBox.Text = book.Author;
        YearBox.Text = book.Year.ToString();
        CopiesBox.Text = book.Availablecopies.ToString();

        GenreBox.SelectedItem = GenreBox.Items
            .Cast<Genre>()
            .FirstOrDefault(g => g.Id == book.Genreid);
    }

    private void SaveClick(object sender, RoutedEventArgs e)
    {
        if (!int.TryParse(YearBox.Text, out int year))
        {
            MessageBox.Show("Год должен быть числом");
            return;
        }

        if (!int.TryParse(CopiesBox.Text, out int copies))
        {
            MessageBox.Show("Количество должно быть числом");
            return;
        }

        if (GenreBox.SelectedItem == null)
        {
            MessageBox.Show("Выберите жанр");
            return;
        }

        LibraryDbContext context = new LibraryDbContext();

        Book book;

        if (bookId.HasValue)
        {
            book = context.Books.Find(bookId);
            if (book == null) return;
        }
        else
        {
            book = new Book();
            context.Books.Add(book);
        }

        book.Title = TitleBox.Text;
        book.Author = AuthorBox.Text;
        book.Year = year;
        book.Availablecopies = copies;
        book.Genreid = ((Genre)GenreBox.SelectedItem).Id;

        context.SaveChanges();

        DialogResult = true;
        Close();
    }

    private void CancelClick(object sender, RoutedEventArgs e)
    {
        Close();
    }
}