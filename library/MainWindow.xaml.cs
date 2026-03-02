using System.Linq;
using System.Windows;
using System.Windows.Controls;
using library.Models;
using Microsoft.EntityFrameworkCore;

namespace library.Windows;

public partial class MainWindow : Window
{
    private User currentUser;

    public MainWindow(User user)
    {
        InitializeComponent();
        currentUser = user;

        SetupRoleUI();
        LoadGenres();
        LoadBooks();
    }

    private void SetupRoleUI()
    {
        if (currentUser.Role == "admin")
        {
            RentButton.Visibility = Visibility.Collapsed;
            MyRentalsButton.Visibility = Visibility.Collapsed;
        }
        else
        {
            AddButton.Visibility = Visibility.Collapsed;
            EditButton.Visibility = Visibility.Collapsed;
            DeleteButton.Visibility = Visibility.Collapsed;
        }
    }
    
    private void LoadGenres()
    {
        LibraryDbContext context = new LibraryDbContext();

        GenreBox.Items.Clear();
        GenreBox.Items.Add("все категории");

        var genres = context.Genres.ToList();

        foreach (var genre in genres)
            GenreBox.Items.Add(genre.Name);

        GenreBox.SelectedIndex = 0;
    }
    
    private void LoadBooks(string selectedGenre = null)
    {
        using var context = new LibraryDbContext();

        var books = context.Books
            .Include(b => b.Genre)
            .AsQueryable();

        if (!string.IsNullOrEmpty(selectedGenre) &&
            selectedGenre != "все категории")
        {
            books = books.Where(b => b.Genre.Name == selectedGenre);
        }

        BooksGrid.ItemsSource = books.ToList();
    }
    
    private void GenreBoxSelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        LoadBooks(GenreBox.SelectedItem?.ToString());
    }
    
    private void MyRentalsClick(object sender, RoutedEventArgs e)
    {
        RentalsWindow window = new RentalsWindow(currentUser);
        window.ShowDialog();
    }
    
    private void RentСlick(object sender, RoutedEventArgs e)
    {
        if (BooksGrid.SelectedItem == null)
        {
            MessageBox.Show("Выберите книгу");
            return;
        }

        Book selected = (Book)BooksGrid.SelectedItem;

        LibraryDbContext context = new LibraryDbContext();

        var book = context.Books.FirstOrDefault(b => b.Id == (int)selected.Id);

        if (book == null)
            return;

        if (book.Availablecopies <= 0)
        {
            MessageBox.Show("Нет доступных экземпляров");
            return;
        }

        var rental = new Rental
        {
            Bookid = book.Id,
            Userid = currentUser.Id,
            Rentdate = DateOnly.FromDateTime(DateTime.Now)
        };

        context.Rentals.Add(rental);
        book.Availablecopies--;

        context.SaveChanges();

        MessageBox.Show("Книга успешно взята в аренду");

        LoadBooks(GenreBox.SelectedItem?.ToString());
    }
    
    private void DeleteСlick(object sender, RoutedEventArgs e)
    {
        if (BooksGrid.SelectedItem == null)
        {
            MessageBox.Show("Выберите книгу");
            return;
        }

        dynamic selected = BooksGrid.SelectedItem;

        if (MessageBox.Show("Удалить книгу?",
                "Подтверждение",
                MessageBoxButton.YesNo) != MessageBoxResult.Yes)
            return;

        LibraryDbContext context = new LibraryDbContext();

        var book = context.Books.Find((int)selected.Id);

        if (book != null)
        {
            context.Books.Remove(book);
            context.SaveChanges();
        }

        LoadBooks(GenreBox.SelectedItem?.ToString());
    }
    
    private void AddClick(object sender, RoutedEventArgs e)
    {
        BookEditWindow window = new BookEditWindow();
        window.ShowDialog();
    
        LoadBooks();
    }
    
    private void EditClick(object sender, RoutedEventArgs e)
    {
        if (BooksGrid.SelectedItem == null)
        {
            MessageBox.Show("Выберите книгу");
            return;
        }
    
        dynamic selected = BooksGrid.SelectedItem;
    
        BookEditWindow window = new BookEditWindow((int)selected.Id);
        window.ShowDialog();
    
        LoadBooks();
    }
}