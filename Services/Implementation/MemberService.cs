using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc.Rendering;
using Microsoft.CodeAnalysis.Elfie.Model.Index;
using Microsoft.EntityFrameworkCore;
using Microsoft.Identity.Client;
using Sym_Connect__Capstone2_.Data;
using Sym_Connect__Capstone2_.Models;
using Sym_Connect__Capstone2_.Models.Enums;
using Sym_Connect__Capstone2_.Services.Interfaces;
using Sym_Connect__Capstone2_.ViewModels;
using Sym_Connect__Capstone2_.ViewModels.Group;
using Sym_Connect__Capstone2_.ViewModels.Member;
using Sym_Connect__Capstone2_.ViewModels.Membership;
using System.Collections.Immutable;
using System.Diagnostics.CodeAnalysis;
using System.Diagnostics.Metrics;

namespace Sym_Connect__Capstone2_.Services.Implementation
{
    public class MemberService : IMemberService
    {
        private readonly AppDbContext _context;
        private readonly CloudinaryService _cloudinary;
        private readonly UserManager<User> _userManager;
        private readonly IEmailService _emailService;


        public MemberService(AppDbContext context, CloudinaryService cloudinary, UserManager<User> userManager, IEmailService emailService)
        {
            _context = context;
            _cloudinary = cloudinary;
            _userManager = userManager;
            _emailService = emailService;
        }

        
        //---- QR TOKEN PART ==== 
        public async Task<string> GetOrCreateQrTokenAsync(int memberId)
        {
            var member = await _context.Members.FindAsync(memberId);
            if(member == null) throw new InvalidOperationException("Member not found.");

            //IF QR token is empty
            //convert to GUID -----
            if (string.IsNullOrEmpty(member.QRToken))
            {
                member.QRToken = Guid.NewGuid().ToString();
                await _context.SaveChangesAsync();
            }

            //return if already have QRToken
            return member.QRToken;
        }


        //======== CONFIRM EMAIL =========
        public async Task<OperationalResult> ConfirmEmailAsync(string userId, string Token)
        {
            var user = await _userManager.FindByIdAsync(userId);
            if(user == null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "User account was not found"
                };
            }

            //email confirmed = true
            var result = await _userManager.ConfirmEmailAsync(user, Token);
            if (!result.Succeeded)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "Email confirmation failed."
                };
            }

            var passwordToken = await _userManager.GeneratePasswordResetTokenAsync(user);

            return new OperationalResult
            {
                Success = true,
                Message = "Email verified successfully.",
                UserId = user.Id,
                PasswordToken = passwordToken
            };


        }

        // ===== SET PASSWORD ==== 
        public async Task<OperationalResult> SetPasswordAsync(string userId, string token, string password)
        {
            var user = await _context.Users.FindAsync(userId);
            if(user == null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "User account was not found."
                };
            }

            var result = await _userManager.ResetPasswordAsync(user, token, password);
            if (!result.Succeeded)
            {
                var errors = string.Join(
                       " ",
                       result.Errors.Select(e => e.Description)
                   );

                return new OperationalResult
                {
                    Success = false,
                    Message = errors
                };
            }

            return new OperationalResult
            {
                Success = true,
                Message = "Password created successfully."
            };

        }

        public async Task<List<int>> GetAllLeaderMemberIdsAsync()
        {
            return await _context.Groups
                .AsNoTracking()
                .Where(g => !g.IsArchived && g.LeaderId != null)
                .Select(g => g.LeaderId!.Value)
                .ToListAsync();
        }

        //========= GET ALL MEMBERS PART ==== 

        public async Task<List<MemberListViewModel>> GetAllMembersAsync()
        {
            var leaderIds = await GetAllLeaderMemberIdsAsync();

            var members = await  _context.Members
                .AsNoTracking()
                .Where(m => m.ApplicationStatus == MembershipApplicationStatus.Approved && m.IsArchive == false)
                .Select(m => new MemberListViewModel
            {
                MemberId = m.MemberId,
                FirstName = m.FirstName,
                MiddleName = m.MiddleName ?? "",
                LastName = m.LastName,
                Email = m.User.Email,
                    PhotoUrl = string.IsNullOrEmpty(m.User.ProfilePictureUrl)
                      ? "/images/default-avatar.png"
                      : m.User.ProfilePictureUrl,
                    ContactNumber = m.ContactNumber,
                    Address = m.Address,
                    BirthDate = m.BirthDate,
                Gender = m.Gender,
                Status = m.Status,
                DateRegistered = m.DateRegistered,
                GroupDetailsVM = m.GroupDetails.Select(gd => new MemberGroupDetailsViewModel
                {
                    GroupDetailsId = gd.GroupDetailsId,
                    GroupId = gd.GroupId,
                    MemberId = gd.MemberId,
                    GroupName = gd.Group.GroupName ?? "",
         
                }).ToList()
            }).ToListAsync();

            foreach (var member in members)
            {
                member.Role = leaderIds.Contains(member.MemberId) ? "Leader" : "Member";
            }

            return members;

        }

        //MEMBER REGISTRATION

        public async Task<List<MembershipApplicantDetailsViewModel>> AllMemberApplicants()
        {
            var members = await _context.Members
                .AsNoTracking()
                .Where(e => e.ApplicationStatus == MembershipApplicationStatus.Pending)
                .Select(e => new MembershipApplicantDetailsViewModel
                {
                    MemberId = e.MemberId,
                    FirstName = e.FirstName,
                    LastName = e.LastName,
                    MiddleName = e.MiddleName,
                    GroupId = e.PreferredGroupId,
                    GroupName = e.PrefferedGroup!= null ? e.PrefferedGroup.GroupName : "",
                                Email = e.User != null
                ? e.User.Email ?? "Unverified"
                : "Unverified",
                    DateApplied = e.DateApplied != null
                    ? e.DateApplied.Value
                    : null
                })
                .ToListAsync();

            return members;
        }

        public async Task<MembershipApplicantDetailsViewModel?>GetApplicantInformationByIdAsync(int id)
        {
            var pendingMember =
                await _context.Members
                    .AsNoTracking()
                    .Where(m =>
                        m.MemberId == id &&
                        m.ApplicationStatus ==
                            MembershipApplicationStatus.Pending)
                    .Select(m =>
                        new MembershipApplicantDetailsViewModel
                        {
                            MemberId = m.MemberId,

                            FirstName = m.FirstName,

                            MiddleName = m.MiddleName,

                            LastName = m.LastName,

                            DateOfBirth = m.BirthDate,

                            Gender = m.Gender,

                            Email =
                                m.User != null
                                    ? m.User.Email ?? "Unverified"
                                    : "Unverified",

                            ContactNumber =
                                m.ContactNumber,

                            Address =
                                m.Address,

                            GroupId =
                                m.PreferredGroupId,

                            GroupName =
                           m.PreferredGroupId != null
                              ? m.PrefferedGroup.GroupName
                                    : "N/A",

                            ProfilePictureUrl =
                                m.User != null
                                    ? m.User.ProfilePictureUrl
                                    : null,

                            Username =
                                m.User != null
                                    ? m.User.UserName ?? ""
                                    : "",
                            AcceptedPrivacy = true,
                            AcceptedGuidelines = true,
                            
                        })
                    .FirstOrDefaultAsync();

            return pendingMember;
        }


        public async Task<OperationalResult> ApproveApplicantAsync(int id)
        {
            var applicant = await _context.Members
                .Include(m => m.User)
                .FirstOrDefaultAsync(e =>
                    e.MemberId == id &&
                    e.ApplicationStatus == MembershipApplicationStatus.Pending);

            if (applicant == null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "Applicant not found."
                };
            }

            if (applicant.User == null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "Applicant account is missing its linked user record."
                };
            }

            applicant.ApplicationStatus = MembershipApplicationStatus.Approved;

            // Approved members should start as not archived
            applicant.IsArchive = false;
            applicant.ArchiveDate = null;

            if (applicant.PreferredGroupId.HasValue)
            {
                bool alreadyAssigned = await _context.GroupDetails
                    .AnyAsync(g =>
                        g.MemberId == applicant.MemberId &&
                        g.GroupId == applicant.PreferredGroupId.Value);

                if (!alreadyAssigned)
                {
                    var groupDetail = new GroupDetails
                    {
                        MemberId = applicant.MemberId,
                        GroupId = applicant.PreferredGroupId.Value
                    };

                    _context.GroupDetails.Add(groupDetail);
                }
            }

            await _context.SaveChangesAsync();

            if (!await _userManager.IsInRoleAsync(applicant.User, "Member"))
            {
                await _userManager.AddToRoleAsync(applicant.User, "Member");
            }

            await _emailService.SendMembershipStatusEmailAsync(
                applicant.User.Email,
                applicant.FullName,
                MembershipApplicationStatus.Approved
            );

            return new OperationalResult
            {
                Success = true,
                Message = $"{applicant.FullName} has been successfully approved as a member of the Salesian Youth Movement."
            };
        }

        public async Task<OperationalResult> RejectApplicantAsync(int id, string reason)
        {
            var applicant = await _context.Members
                .Include(m => m.User)
                .Where(e => e.MemberId == id
                && e.ApplicationStatus == MembershipApplicationStatus.Pending).FirstOrDefaultAsync();
            if (applicant == null) return new OperationalResult { Success = false, Message = "Applicant not found" };

            if (applicant.User == null)
                return new OperationalResult { Success = false, Message = "Applicant account is missing its linked user record. Please contact support." };


            applicant.ApplicationStatus = MembershipApplicationStatus.Rejected;
            await _context.SaveChangesAsync();

            await _emailService.SendMembershipStatusEmailAsync(
       applicant.User.Email,
       applicant.FullName,
       MembershipApplicationStatus.Rejected,
       reason
               );
            return new OperationalResult { Success = true, Message = $"{applicant.FullName} has been successfully rejected" };

        }

        public async Task<ApproveMembershipViewModel?> GetMemberForApprovalAsync(int memberId)
        {
            return await _context.Members
                .AsNoTracking()
                .Where(m =>
                    m.MemberId == memberId &&
                    m.ApplicationStatus == MembershipApplicationStatus.Pending)
                .Select(m => new ApproveMembershipViewModel
                {
                    MemberId = m.MemberId,

                    FullName =
                        m.FirstName + " " +
                        (string.IsNullOrWhiteSpace(m.MiddleName)
                            ? ""
                            : m.MiddleName.Substring(0, 1) + ". ") +
                        m.LastName,

                    GroupName = m.PreferredGroupId != null
                        ? m.PrefferedGroup.GroupName
                        : "No Group"
                })
                .FirstOrDefaultAsync();
        }

        public async Task<RejectMembershipViewModel?> GetMemberForRejectionAsync(int memberId)
        {
            return await _context.Members
                .AsNoTracking()
                .Where(m =>
                    m.MemberId == memberId &&
                    m.ApplicationStatus == MembershipApplicationStatus.Pending)
                .Select(m => new RejectMembershipViewModel
                {
                    MemberId = m.MemberId,

                    FullName =
                        m.FirstName + " " +
                        (string.IsNullOrWhiteSpace(m.MiddleName)
                            ? ""
                            : m.MiddleName.Substring(0, 1) + ". ") +
                        m.LastName
                })
                .FirstOrDefaultAsync();
        }



        public async Task <Member?> GetMemberByIdAsync(int id)
        {
            return await _context.Members
                .Include(gd => gd.GroupDetails)
                       .ThenInclude(g => g.Group)
                .Include(m => m.User)
              .FirstOrDefaultAsync(m => m.MemberId == id);
        }

        public async Task<MemberDetailsViewModel?> GetMemberDetailsByIdAsync(int id)
        {
            var attendanceCheck = await _context.Attendances
                .CountAsync(m => m.MemberId == id && m.Status == "Present");   

            var member = await _context.Members
                .AsNoTracking()
                .Where(m => m.MemberId == id)
                .Select(m => new MemberDetailsViewModel
                {
                    memberId = m.MemberId,
                    FullName = m.FullName,
                    BirthDate = m.BirthDate,
                    Gender = m.Gender,
                    Status = m.Status,
                    DateApplied = m.DateApplied,
                    MemberSince = m.DateRegistered,
                    Email = m.User != null && m.User.Email != null
                    ? m.User.Email
                        : "No Email",
                    IsEmailConfirmed = m.User != null
                   ? m.User.EmailConfirmed
                   : false,
                    ContactNumber = m.ContactNumber,
                    Address = m.Address,
                    PhotoUrl =
                    m.User != null &&
                    !string.IsNullOrEmpty(m.User.ProfilePictureUrl)
                ? m.User.ProfilePictureUrl
                : "/images/default-avatar.png",

                    EventAttendedCount = attendanceCheck,
                    groupDetails = m.GroupDetails
                    .Select(g => new GroupDetailsViewModel
                    {
                        GroupName = g.Group.GroupName,
                        DateJoined = g.DateJoined
                    })
                    .ToList()
                }).FirstOrDefaultAsync();
            return member;
        }


        public async Task<OperationalResult> CreateMember(MembersCreateViewModel vm, IFormFile? photo)
        {
            var existingUser = await _userManager.FindByEmailAsync(vm.Email);
            if (existingUser != null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "This email is already registered"
                };
            }

                var member = new Member
                {
                    FirstName = vm.FirstName,
                    LastName = vm.LastName,
                    MiddleName = vm.MiddleName,
                    ContactNumber = vm.ContactNumber,
                    Province = vm.Province,
                    Barangay = vm.Barangay,
                    IsArchive = false,
                    ArchiveDate = null,
                    City = vm.City,
                    Country = vm.Country,
                    Address = BuildAddress(vm.Barangay, vm.City, vm.Province, vm.Country),
                    DateRegistered = DateTime.Now,
                    BirthDate = vm.BirthDate,
                    Gender = vm.Gender,
                    Status = vm.Status
                };

                

                _context.Members.Add(member);
                await _context.SaveChangesAsync();


                //add user account fk to user table
                var user = new User
                {
                    UserName = vm.Email,
                    Email = vm.Email,
                    DisplayName = member.FirstName + " " + member.LastName,
                    EmailConfirmed = false,
                    MemberId = member.MemberId
                };



                var createResult = await _userManager.CreateAsync(user);
                if (!createResult.Succeeded)
                {
                    var errors = string.Join(" ", createResult.Errors.Select(e => e.Description));
                    return new OperationalResult { Success = false, Message = $"Could not create account: {errors}" };
                }

                member.UserId = user.Id;
                await _context.SaveChangesAsync();

                if (photo != null)
                {
                    var url = await _cloudinary.UploadProfilePicture(photo, member.MemberId.ToString());
                    if (url != null)
                    {
                        member.User.ProfilePictureUrl = url;
                        await _context.SaveChangesAsync();
                    }
                }
                else if (!string.IsNullOrWhiteSpace(vm.PhotoUrl))
                {
                    member.User.ProfilePictureUrl = vm.PhotoUrl.Trim();
                    await _context.SaveChangesAsync();
                }

                //generate email token waiting for member to confirm the email = pending email 0
                var token = await _userManager.GenerateEmailConfirmationTokenAsync(user);
                return new OperationalResult
                {
                    Success = true,
                    Message = "Member added successfully!",
                    UserId = user.Id,
                    EmailConfirmationToken = token

                };

            }
           
        

        public async Task UpdateMemberAsync(MembersEditViewModel vm, IFormFile? photo)
        {
            var member = await _context.Members.FindAsync(vm.memberId);
            if (member == null) return; // or throw, depending on how you want to handle a missing record

            member.FirstName = vm.FirstName;
            member.LastName = vm.LastName;
            member.MiddleName = vm.MiddleName;
            member.User?.Email = vm.Email;
            member.ContactNumber = vm.ContactNumber;
            member.Province = vm.Province;
            member.Barangay = vm.Barangay;
            member.City = vm.City;
            member.Country = vm.Country;
            member.Address = BuildAddress( vm.Barangay, vm.City, vm.Province, vm.Country);
            member.BirthDate = vm.BirthDate;
            member.Gender = vm.Gender;
            member.Status = vm.Status;
            member.User.EmailConfirmed = vm.IsEmailConfirmed;

            await _context.SaveChangesAsync();

            if (photo != null)
            {
                var url = await _cloudinary.UploadProfilePicture(photo, member.MemberId.ToString());
                if (url != null)
                {
                    member.User.ProfilePictureUrl = url;
                    await _context.SaveChangesAsync(); 
                }
            }
            else if (!string.IsNullOrWhiteSpace(vm.PhotoUrl))
            {
                member.User.ProfilePictureUrl = vm.PhotoUrl.Trim();
                await _context.SaveChangesAsync();
            }
        }

        public async Task DeleteMemberAsync(int id)
        {
           var getMember = await _context.Members.FindAsync(id);
            if (getMember == null) { return; }

            var groupMember = await _context.Groups.Where(m => m.LeaderId == id).ToListAsync();

            foreach(var leader in groupMember)
            {
                leader.LeaderId = null;
            }

            if (getMember != null)
            {
                _context.Members.Remove(getMember);
                await _context.SaveChangesAsync();
            }
        }

        public async Task<bool> MemberExists(int id)
        {
           return await _context.Members.AnyAsync(m => m.MemberId == id);
        }

        public async Task<List<Member>> GetMemberOptionsAsync(int groupId)
        {
            return await _context.Members
                .Where(e => e.Status == "Active" && e.IsArchive == false &&
                            !_context.GroupDetails.Any(gd => gd.GroupId == groupId && gd.MemberId == e.MemberId))
                .ToListAsync();
        }

        private static string BuildAddress( string barangay, string city, string province, string country)
        {
            var parts = new[] { barangay, city, province, country }
                .Where(p => !string.IsNullOrWhiteSpace(p));

            return string.Join(", ", parts);
        }




        //====== ANNOUNCEMENTS =========
        public async Task<(int? GroupId, bool IsLeader)> GetAnnouncementContextAsync(int memberId)
        {
            var leaderGroup = await _context.Groups
                .AsNoTracking().FirstOrDefaultAsync(g => 
                g.LeaderId == memberId && g.IsArchived == false);

            if(leaderGroup != null)
            {
                return (leaderGroup.GroupId, true);
            }

            var memberGroupId = await _context.GroupDetails
                .AsNoTracking()
                .Where(e => e.MemberId == memberId)
                .Select(gd => (int?)gd.GroupId).FirstOrDefaultAsync();


            return (
                    memberGroupId,
                    false
                );
        }

        public async Task<int> GetTotalCountAsync()
        {
            return await _context.Members.Where(m => m.Status != "Inactive" && m.IsArchive == false).CountAsync();
        }

        public async Task<ArchiveMemberViewModel?> GetArchiveMemberAsync(int id)
        {
            var member = await _context.Members
                .AsNoTracking()
                .Where(m =>
                    m.MemberId == id &&
                    m.ApplicationStatus == MembershipApplicationStatus.Approved &&
                    m.IsArchive == false)
                .Select(m => new ArchiveMemberViewModel
                {
                    MemberId = m.MemberId,
                    FirstName = m.FirstName,
                    MiddleName = m.MiddleName,
                    LastName = m.LastName,
                    EarnedPoints = m.EarnedPoints,

                    GroupName = m.GroupDetails
                        .Select(g => g.Group.GroupName)
                        .FirstOrDefault() ?? "No Group"
                })
                .FirstOrDefaultAsync();

            return member;
        }



        public async Task<OperationalResult> ArchiveMemberAsync(int memberId)
        {
            var member = await _context.Members
                .Include(m => m.GroupDetails)
                .FirstOrDefaultAsync(m => m.MemberId == memberId);

            if (member == null)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "Member was not found."
                };
            }

            if (member.ApplicationStatus != MembershipApplicationStatus.Approved)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "Only approved members can be archived."
                };
            }

            if (member.IsArchive ==  true)
            {
                return new OperationalResult
                {
                    Success = false,
                    Message = "This member is already archived."
                };
            }

            // Remove member from their group
            var groupDetails = member.GroupDetails.ToList();

            if (groupDetails.Any())
            {
                _context.GroupDetails.RemoveRange(groupDetails);
            }

            // If this member is a group leader,
            // remove them as the group's leader.
            var leaderGroups = await _context.Groups
                .Where(g => g.LeaderId == memberId)
                .ToListAsync();

            foreach (var group in leaderGroups)
            {
                group.LeaderId = null;
            }

            // Archive member
            member.IsArchive = true;
            member.ArchiveDate = DateTime.UtcNow;
            member.Status = "Inactive";
            member.PreferredGroupId = null;

            // Disable their Identity account
            if (!string.IsNullOrEmpty(member.UserId))
            {
                var user = await _userManager.FindByIdAsync(member.UserId);

                if (user != null)
                {
                    await _userManager.SetLockoutEnabledAsync(user, true);

                    await _userManager.SetLockoutEndDateAsync(
                        user,
                        DateTimeOffset.MaxValue
                    );

                    // Updates the security stamp.
                    // Useful for invalidating existing authentication.
                    await _userManager.UpdateSecurityStampAsync(user);
                }
            }

            await _context.SaveChangesAsync();

            return new OperationalResult
            {
                Success = true,
                Message = "Member archived successfully. Their account has been disabled."
            };
        }

        public async Task<MemberAttendanceRateViewModel?> AttendanceRate(int memberId)
        {
            var Specificmember = await _context.Members.FirstOrDefaultAsync(e => e.IsArchive == false && e.MemberId == memberId);

            if (Specificmember == null) return null;

            var attendance = await _context.Attendances
                .Include(me => me.Member)
                .Where(e => e.MemberId == memberId).ToListAsync();

            var member = attendance.FirstOrDefault();
           
            
            if (!attendance.Any()) return new MemberAttendanceRateViewModel {
                FullName = member.Member.FullName,
                memberId = member.MemberId,
                PresentCount = 0,
                LateCount = 0,
                AbsentsCount = 0,
                Percentage = 0,
                Total = 0
            };

            int presentCount = attendance.Count(e => e.Status == "Present");
            int LateCount = attendance.Count(e => e.Status == "Late");
            int AbsentCount = attendance.Count(e => e.Status == "Absent");

            int total = presentCount + LateCount + AbsentCount;
            if (total == 0) return null;
            double Rate = ((double)presentCount + LateCount)/ total * 100;

                var vm = new MemberAttendanceRateViewModel
                {
                    FullName = member.Member.FullName,
                    memberId = member.MemberId,
                    PresentCount = presentCount,
                    LateCount = LateCount,
                    AbsentsCount = AbsentCount,
                    Percentage = Rate,
                    Total = total
                };
                return vm;
            


        }


        public async Task<ArchivedMemberDetailsViewModel?> GetArchivedDetailsAsync(int id)
        {
            return await _context.Members
                .AsNoTracking()
                .Where(m => m.MemberId == id && m.IsArchive == true)
                .Select(m => new ArchivedMemberDetailsViewModel
                {
                    MemberId = m.MemberId,
                    FullName = m.FullName,
                    Email = m.User != null
                        ? m.User.Email
                        : "No email",
                    PhotoUrl = m.User.ProfilePictureUrl,
                    ContactNumber = m.ContactNumber,
                    Gender = m.Gender,
                    BirthDate = m.BirthDate,
                    Address = m.Address,
                    MemberSince = m.DateRegistered,
                    
                    Status = m.Status,
                    PreviousPoints = m.EarnedPoints,
                    ArchiveDate = m.ArchiveDate,

                    GroupName = m.GroupDetails
                .Where(gd => gd.Group != null)
                .Select(gd => gd.Group!.GroupName)
                .FirstOrDefault() ?? "No Group",

                })
                .FirstOrDefaultAsync();
        }

    }
}
