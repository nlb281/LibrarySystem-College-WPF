using System.Linq;
using System.Windows;
using library.Models;

namespace library.Windows;

public partial class LoginWindow : Window
{
    public LoginWindow()
    {
        InitializeComponent();
    }

    private void LoginClick(object sender, RoutedEventArgs e)
    {
        LibraryDbContext context = new LibraryDbContext();

        var user = context.Users
            .FirstOrDefault(u => u.Login == LoginBox.Text
                                 && u.Password == PasswordBox.Password);

        if (user != null)
        {
            MainWindow main = new MainWindow(user);
            main.Show();
            this.Close();
        }
        else
        {
            MessageBox.Show("Неверный логин или пароль");
        }
    }
}