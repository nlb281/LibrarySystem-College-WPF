using System;
using System.Collections.Generic;

namespace library.Models;

public partial class Book
{
    public int Id { get; set; }

    public string Title { get; set; } = null!;

    public string Author { get; set; } = null!;

    public int Year { get; set; }

    public int Availablecopies { get; set; }

    public int Genreid { get; set; }

    public virtual Genre Genre { get; set; } = null!;

    public virtual ICollection<Rental> Rentals { get; set; } = new List<Rental>();
}
