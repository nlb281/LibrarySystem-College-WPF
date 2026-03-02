using System.Linq;
using System.Windows;
using library.Models;

namespace library.Windows;

public partial class RentalsWindow : Window
{
    private User currentUser;

    public RentalsWindow(User user)
    {
        InitializeComponent();
        currentUser = user;

        LoadRentals();
    }

    private void LoadRentals()
    {
        LibraryDbContext context = new LibraryDbContext();

        var rentals = context.Rentals
            .Where(r => r.Userid == currentUser.Id)
            .Select(r => new
            {
                r.Book.Title,
                r.Book.Author,
                r.Rentdate
            })
            .ToList();

        RentalsGrid.ItemsSource = rentals;
    }

    private void CloseClick(object sender, RoutedEventArgs e)
    {
        this.Close();
    }
}