public class Order
{
    public int Id { get; set; }
    public string UserEmail { get; set; } = string.Empty;
    public DateTime OrderDate { get; set; } = DateTime.Now;
    public double TotalAmount { get; set; }
    public List<OrderItem> OrderItems { get; set; } = new();
}