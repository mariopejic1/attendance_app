using Microsoft.AspNetCore.Mvc;
using backend.Data;
using backend.Models;

namespace backend.Controllers;

[ApiController]
[Route("api/[controller]")]
public class AttendanceController : ControllerBase {
    private readonly ApplicationDbContext _context;
    public AttendanceController(ApplicationDbContext context) => _context = context;

    [HttpPost("checkin")]
    public async Task<IActionResult> CheckIn([FromBody] Attendance record) {
        record.Timestamp = DateTime.UtcNow;
        _context.Attendances.Add(record);
        await _context.SaveChangesAsync();
        return Ok(new { message = "Checked in successfully" });
    }
}