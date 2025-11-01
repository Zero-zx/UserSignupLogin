using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using UserSignupLogin.Models;

namespace UserSignupLogin.Controllers
{
    public class HomeController : Controller
    {
        DBuserSignupLoginEntities db = new DBuserSignupLoginEntities();

        // GET: Home
        public ActionResult Index()
        {
            // Lấy danh sách sản phẩm để hiển thị trên trang Home
            var sanPhams = db.SanPhams.ToList();
            return View(sanPhams);
        }

        public ActionResult Signup()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Signup(TBLUserInfo tBLUserInfo)
        {
            if (db.TBLUserInfoes.Any(x => x.UsernameUs == tBLUserInfo.UsernameUs))
            {
                ViewBag.Notification = "This account has already existed";
                return View();
            }
            else
            {
                db.TBLUserInfoes.Add(tBLUserInfo);
                db.SaveChanges();

                Session["IdUsSS"] = tBLUserInfo.IdUs.ToString();
                Session["UsernameSS"] = tBLUserInfo.UsernameUs.ToString();
                return RedirectToAction("Index", "Home");
            }
        }

        public ActionResult Logout()
        {
            Session.Clear();
            return RedirectToAction("Index", "Home");
        }
        [HttpGet]
        public ActionResult Login()
        {
            return View();
        }
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Login(TBLUserInfo tBLUserInfo)
        {
            var checkLogin = db.TBLUserInfoes.Where(x => x.UsernameUs.Equals(tBLUserInfo.UsernameUs) && x.PasswordUs.Equals(tBLUserInfo.PasswordUs)).FirstOrDefault();
            if (checkLogin != null)
            {
                Session["IdUsSS"] = checkLogin.IdUs.ToString();
                Session["UsernameSS"] = checkLogin.UsernameUs.ToString();
                return RedirectToAction("Index", "Home");
            }
            else
            {
                ViewBag.Notification = "Wrong Username or password";
            }
            return View();
        }

        // GET: Home/Details/5
        public ActionResult Details(int? id)
        {
            if (id == null)
            {
                return RedirectToAction("Index");
            }

            var sanPham = db.SanPhams.Find(id);
            if (sanPham == null)
            {
                return HttpNotFound();
            }

            return View(sanPham);
        }

        // Kiểm tra đăng nhập
        private bool IsLoggedIn()
        {
            return Session["UsernameSS"] != null;
        }

        // GET: Home/ListUsers
        public ActionResult ListUsers()
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            var users = db.TBLUserInfoes.ToList();
            return View(users);
        }

        // GET: Home/UserDetails/5
        public ActionResult UserDetails(int? id)
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            if (id == null)
            {
                return RedirectToAction("ListUsers");
            }

            var user = db.TBLUserInfoes.Find(id);
            if (user == null)
            {
                return HttpNotFound();
            }

            return View(user);
        }

        // GET: Home/EditUser/5
        public ActionResult EditUser(int? id)
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            if (id == null)
            {
                return RedirectToAction("ListUsers");
            }

            var user = db.TBLUserInfoes.Find(id);
            if (user == null)
            {
                return HttpNotFound();
            }

            return View(user);
        }

        // POST: Home/EditUser/5
        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult EditUser(TBLUserInfo tBLUserInfo)
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            if (ModelState.IsValid)
            {
                var existingUser = db.TBLUserInfoes.Find(tBLUserInfo.IdUs);
                if (existingUser != null)
                {
                    // Kiểm tra username trùng lặp (trừ chính nó)
                    if (db.TBLUserInfoes.Any(x => x.UsernameUs == tBLUserInfo.UsernameUs && x.IdUs != tBLUserInfo.IdUs))
                    {
                        ViewBag.Notification = "Tên đăng nhập này đã tồn tại";
                        return View(tBLUserInfo);
                    }

                    existingUser.UsernameUs = tBLUserInfo.UsernameUs;
                    existingUser.PasswordUs = tBLUserInfo.PasswordUs;
                    db.SaveChanges();

                    // Nếu là user đang đăng nhập, cập nhật session
                    if (Session["IdUsSS"] != null && Session["IdUsSS"].ToString() == tBLUserInfo.IdUs.ToString())
                    {
                        Session["UsernameSS"] = tBLUserInfo.UsernameUs;
                    }

                    return RedirectToAction("ListUsers");
                }
            }

            return View(tBLUserInfo);
        }

        // GET: Home/DeleteUser/5
        public ActionResult DeleteUser(int? id)
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            if (id == null)
            {
                return RedirectToAction("ListUsers");
            }

            var user = db.TBLUserInfoes.Find(id);
            if (user == null)
            {
                return HttpNotFound();
            }

            return View(user);
        }

        // POST: Home/DeleteUser/5
        [HttpPost, ActionName("DeleteUser")]
        [ValidateAntiForgeryToken]
        public ActionResult DeleteUserConfirmed(int id)
        {
            if (!IsLoggedIn())
            {
                return RedirectToAction("Login", "Home");
            }

            var user = db.TBLUserInfoes.Find(id);
            if (user != null)
            {
                // Nếu là user đang đăng nhập, đăng xuất trước khi xóa
                if (Session["IdUsSS"] != null && Session["IdUsSS"].ToString() == id.ToString())
                {
                    Session.Clear();
                    db.TBLUserInfoes.Remove(user);
                    db.SaveChanges();
                    return RedirectToAction("Login", "Home");
                }

                db.TBLUserInfoes.Remove(user);
                db.SaveChanges();
            }

            return RedirectToAction("ListUsers");
        }
    }
}