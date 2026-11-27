# 💼 SabzLearn Backend — for sale ($10)

The complete **Django 5 backend** behind the [sabzlearn-frontend](https://github.com/pixel24-0/sabzlearn-frontend) storefront. It is **not in this public repository** — it is sold privately and **delivered to the buyer after purchase**.

> <img src="../assets/shir-o-khorshid.svg" width="28" alt="Shir-o-Khorshid" valign="middle"> نسخه فارسی پایین همین فایل.

---

## What the buyer receives

| | |
|---|---|
| **Price** | **$10** — one payment, full source, no subscription |
| **Delivery** | After payment, the complete ZIP is sent directly to you (code + docs + tests + deployment recipes) |
| **Contact** | [syx4000.s@gmail.com](mailto:syx4000.s@gmail.com) |

**Contents of the package**

* Full Django 5 project — 28 Python files, **67 API endpoints**
* **94 automated tests** (the whole API surface: auth, ownership, edge cases)
* API reference documentation (`docs/API.md`)
* Deployment recipes: cPanel Passenger, nginx + gunicorn, one-command `start.sh`
* The exact API contract this frontend talks to — plug them together and the store works

## Security — full coverage

The backend is **security-focused by design**, and that claim is backed by the test suite, not by words:

* **Token authentication** — sessions/stateless tokens handled in one place, not sprinkled through views
* **OTP login flow** — phone-number login with one-time codes, expiry and single-use enforcement
* **Ownership scoping** — every object query is filtered by the requesting user; users can only read and mutate their own carts, orders, wallet and tickets (covered by dedicated tests)
* **Rate limiting** — a dedicated throttle layer on sensitive endpoints (login/OTP) against brute-force
* **Sandbox payments** — payment flow isolated in a sandbox mode, no real gateway keys in the code
* **94 tests green in CI** — every push runs the full suite on Python 3.11 and 3.12 (GitHub Actions)

## Feature scope

Authentication (token + OTP) · courses & categories · article/blog module · cart with coupons · orders & checkout · wallet & transactions · support tickets · user dashboard · admin console · sandbox payment gateway · deployment recipes.

## Fair-use terms

One purchase = one project licence: use it for your own store or your client's project. Reselling or publishing the source itself is not allowed. Support: bug reports answered over email after purchase.

---

# <img src="../assets/shir-o-khorshid.svg" width="28" alt="Shir-o-Khorshid" valign="middle"> بک‌اند سبزلرن — برای فروش (۱۰ دلار)

بک‌اند کامل **Django 5** پشت فروشگاه [sabzlearn-frontend](https://github.com/pixel24-0/sabzlearn-frontend). این کد **در ریپوی عمومی نیست** — خصوصی فروخته می‌شه و **بعد از خرید تحویل خریدار داده می‌شه**.

| | |
|---|---|
| **قیمت** | **۱۰ دلار** — یک بار پرداخت، سورس کامل، بدون اشتراک |
| **تحویل** | بعد از پرداخت، ZIP کامل مستقیم برات ارسال می‌شه (کد + مستندات + تست‌ها + رسپی استقرار) |
| **ارتباط** | [syx4000.s@gmail.com](mailto:syx4000.s@gmail.com) |

**چیزهایی که تحویل می‌گیری**

* پروژه کامل Django 5 — ۲۸ فایل پایتون، **۶۷ اندپوینت API**
* **۹۴ تست خودکار** (کل سطح API: احراز هویت، مالکیت داده، حالت‌های مرزی)
* مستندات مرجع API (`docs/API.md`)
* رسپی استقرار: cPanel Passenger، nginx + gunicorn، استارت تک‌دستوری
* همون قرارداد API که این فرانت‌اند باهاش حرف می‌زنه — وصلشون کن، فروشگاه کار می‌کنه

## امنیت — پوشش کامل

بک‌اند **امنیت‌محور طراحی شده** و این ادعا با مجموعه تست پشتشه، نه با حرف:

* **احراز هویت توکنی** — مدیریت متمرکز توکن‌ها، بدون پخش‌شدگی توی viewها
* **ورود OTP** — لاگین با شماره موبایل و کد یک‌بارمصرف، با انقضا و مصرف‌یکتا
* **محدودسازی مالکیت** — هر کوئری فیلتر کاربرِ درخواست‌کننده است؛ هر کس فقط سبد، سفارش، کیف پول و تیکت خودش رو می‌بینه (با تست اختصاصی)
* **Rate limiting** — لایه اختصاصی محدودسازی روی اندپوینت‌های حساس (لاگین/OTP) در برابر حمله‌ی جبرویی
* **پرداخت آزمایشی** — جریان پرداخت در حالت sandbox ایزوله است؛ هیچ کلید درگاه واقعی توی کد نیست
* **۹۴ تست سبز در CI** — هر پوش کل مجموعه روی Python 3.11 و 3.12 اجرا می‌شه (GitHub Actions)

## دامنه‌ی امکانات

احراز هویت (توکن + OTP) · دوره‌ها و دسته‌بندی‌ها · ماژول مقالات · سبد خرید با کد تخفیف · سفارش و تسویه · کیف پول و تراکنش‌ها · تیکت پشتیبانی · داشبورد کاربر · پنل مدیریت · درگاه پرداخت آزمایشی · رسپی استقرار.

## شرایط استفاده

هر خرید = لایسنس یک پروژه: برای فروشگاه خودت یا پروژه‌ی کارفرمات استفاده کن. فروش مجدد یا انتشار عمومی سورس مجاز نیست. پشتیبانی: گزارش باگ بعد از خرید با ایمیل پاسخ داده می‌شه.
