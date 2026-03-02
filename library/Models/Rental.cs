using System;
using System.Collections.Generic;

namespace library.Models;

public partial class Rental
{
    public int Id { get; set; }

    public int Userid { get; set; }

    public int Bookid { get; set; }

    public DateOnly Rentdate { get; set; }

    public virtual Book Book { get; set; } = null!;

    public virtual User User { get; set; } = null!;
}
