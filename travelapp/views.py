from django.shortcuts import render
from django.http import HttpResponseRedirect, HttpResponse
from .models import*
from django.conf import settings
from django.conf.urls.static import static
import datetime
from datetime import date
from django.shortcuts import render
from django.http import JsonResponse
# from .gemini_helper import GeminiTripPlanner
# Create your views here.


# def index(request):
#     return render(request, "index.html")


# _____________________________________________-
def index1(request):
    var=tb_category.objects.all()
    cat=tb_category.objects.all()
    return render(request, "index1.html",{'var':var,'cat':cat})


def about(request):
    return render(request, "about.html")


def contact(request):
    if request.method == "POST":
        name = request.POST['name']
        email = request.POST['email']
        sub = request.POST['sub']
        msg = request.POST['msg']
        date = datetime.date.today()
        tb_contact(name=name, email=email, sub=sub, msg=msg, date=date).save()
        return render(request, 'contact.html')
    else:
        return render(request, "contact.html")


def register(request):
    if request.method == "POST":
        name = request.POST['name']
        pswd = request.POST['pswd']
        phone = request.POST['phone']
        email = request.POST['email']
        address = request.POST['address']
        tb_register(Name=name, Pswd=pswd, Email=email, Phone=phone,
                    Address=address, Utype='user').save()
        return HttpResponseRedirect('/')
    else:
        return render(request, "register.html")


def job_seeker_register(request):
    if request.method == "POST":
        name = request.POST['name']
        pswd = request.POST['pswd']
        phone = request.POST['phone']
        email = request.POST['email']
        address = request.POST['address']
        tb_register(Name=name, Pswd=pswd, Email=email, Phone=phone,
                    Address=address, Utype='job_seeker').save()
        return HttpResponseRedirect('/')
    else:
        return render(request, "job_seeker_register.html")


def login(request):
    if request.method == "POST":
        pswd = request.POST['pswd']
        email = request.POST['email']
        var = tb_register.objects.all().filter(
            Pswd=pswd, Email=email, Utype='job_seeker')
        var2 = tb_register.objects.all().filter(Pswd=pswd, Email=email, Utype='user')
        var3 = tb_admin.objects.all().filter(Pswd=pswd, Email=email)
        var4 = tb_Guide.objects.all().filter(Email=email, Pswd=pswd)
        if var:
            for x in var:
                request.session['id'] = x.id
            return render(request, 'Jobseeker/jobseeker_home.html')
        elif var2:
            for x in var2:
                request.session['id'] = x.id
            return render(request, 'User/user_home.html')
        elif var3:
            for x in var3:
                request.session['id'] = x.id
            return render(request, 'Admin/admin_home.html')
        elif var4:
            for x in var4:
                request.session['id'] = x.id
            return render(request, 'Guide/guide_home.html')
        else:
            txt = """<script>alert("Invalid user Credentials....");window.location='/login/';</script>"""
            return HttpResponse(txt)
            # return render(request,"login.html")
    else:
        return render(request, "login.html")


def logout(request):
    if request.session.has_key('id'):
        del request.session['id']
        logout(request)
        return HttpResponseRedirect('/login/')

# _______________________________Admin_______________________________


def admin_home(request):
    return render(request, "Admin/admin_home.html")


def admin_add_category(request):
    if request.method == "POST":
        category = request.POST['category']
        location = request.POST['location']
        description = request.POST['description']
        img = request.FILES['img']
        tb_category(category=category, location=location,
                    decription=description, img=img).save()
        return render(request, 'Admin/admin_add_category.html')
    else:
        return render(request, 'Admin/admin_add_category.html')


def admin_view_category(request):
    var = tb_category.objects.all()
    return render(request, "Admin/admin_view_category.html", {'var': var})


def admin_delete_category(request):
    ii = request.GET['id']
    tb_category.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/admin_view_category/')


def admin_view_user(request):
    var = tb_register.objects.all().filter(Utype='user')
    return render(request, 'Admin/admin_view_user.html', {'var': var})


def admin_add_guide(request):
    if request.method == "POST":
        name = request.POST['name']
        pswd = request.POST['pswd']
        phone = request.POST['phone']
        email = request.POST['email']
        address = request.POST['address']
        tb_Guide(Name=name, Pswd=pswd, Email=email, Phone=phone,
                 Address=address, status='pending').save()
        return render(request, 'Admin/admin_add_guide.html')
    else:
        return render(request, 'Admin/admin_add_guide.html')


def admin_view_guide(request):
    var = tb_Guide.objects.all()
    return render(request, 'Admin/admin_view_guide.html', {'var': var})


def admin_delete_guide(request):
    ii = request.GET['id']
    var = tb_Guide.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/admin_view_guide/')


def admin_add_doctor(request):
    if request.method == "POST":
        doctor_name = request.POST['doctor_name']
        department = request.POST['department']
        doctor_phone = request.POST['doctor_phone']
        hospital_name = request.POST['hospital_name']
        hospital_phone = request.POST['hospital_phone']
        hospital_addr = request.POST['hospital_addr']
        tb_doctorinfo(doctor_name=doctor_name, department=department, doctor_phone=doctor_phone,
                      hospital_name=hospital_name, hospital_phone=hospital_phone, hospital_addr=hospital_addr, status='pending').save()
        return render(request, 'Admin/admin_add_doctor.html')
    else:
        return render(request, 'Admin/admin_add_doctor.html')


def admin_view_doctor(request):
    var = tb_doctorinfo.objects.all()
    return render(request, 'Admin/admin_view_doctor.html', {'var': var})


def admin_delete_doctor(request):
    ii = request.GET['id']
    var = tb_doctorinfo.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/admin_view_doctor/')


def admin_add_hotel(request):
    if request.method == "POST":
        hotel_name = request.POST['hotel_name']
        hotel_addr = request.POST['hotel_addr']
        hotel_phone = request.POST['hotel_phone']
        hotel_country = request.POST['hotel_country']
        hotel_state = request.POST['hotel_state']
        hotel_email = request.POST['hotel_email']
        hotel_website = request.POST['hotel_website']
        tb_hotelinfo(hotel_name=hotel_name, hotel_addr=hotel_addr, hotel_phone=hotel_phone,
                     hotel_country=hotel_country, hotel_state=hotel_state, hotel_email=hotel_email, hotel_website=hotel_website, status='pending').save()
        return render(request, 'Admin/admin_add_hotel.html')
    else:
        return render(request, 'Admin/admin_add_hotel.html')


def admin_view_hotel(request):
    var = tb_hotelinfo.objects.all()
    return render(request, 'Admin/admin_view_hotel.html', {'var': var})


def admin_delete_hotel(request):
    ii = request.GET['id']
    var = tb_hotelinfo.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/admin_view_hotel/')


def admin_view_feedback(request):
    var = tb_feedback.objects.all().filter(guide='')
    return render(request, 'Admin/admin_view_feedback.html', {'var': var})


def admin_view_questions(request):
    var = tb_question.objects.all()
    return render(request, 'Admin/admin_view_questions.html', {'var': var})


def admin_reply(request):
    if request.method == "POST":
        reply = request.POST['reply']
        idd = request.POST['ii']
        tb_question.objects.all().filter(id=idd).update(reply=reply)
        return HttpResponseRedirect('/admin_view_questions/')
    else:
        ii = request.GET['id']
        var = tb_question.objects.all().filter(id=ii)
        return render(request, 'Admin/admin_reply.html', {'var': var, 'ii': ii})


def admin_view_recruitment(request):
    var = tb_resume.objects.all()
    return render(request, 'Admin/admin_view_recruitment.html', {'var': var})


def admin_view_blog(request):
    var = tb_blog.objects.all()
    return render(request, 'Admin/admin_view_blog.html', {'var': var})


def admin_delete_blog(request):
    ii = request.GET['id']
    tb_blog.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/admin_view_blog/')


def admin_view_enquiry(request):
    var = tb_contact.objects.all()
    return render(request, 'Admin/admin_view_enquiry.html', {'var': var})


def admin_view_booking(request):
    var = tb_booking.objects.all()
    return render(request, 'Admin/admin_view_booking.html', {'var': var})

# _______________________________Job Seeker_______________________________


def jobseeker_home(request):
    return render(request, "Jobseeker/jobseeker_home.html")


def jobseeker_profile(request):
    myid = request.session['id']
    var = tb_register.objects.all().filter(id=myid, Utype='job_seeker')
    return render(request, "Jobseeker/jobseeker_profile.html", {'var': var})


def jobseeker_edit_profile(request):
    myid = request.session['id']
    if request.method == "POST":
        name = request.POST['name']
        pswd = request.POST['pswd']
        phone = request.POST['phone']
        email = request.POST['email']
        address = request.POST['address']
        tb_register.objects.all().filter(id=myid).update(
            Name=name, Email=email, Pswd=pswd, Phone=phone, Address=address)
        return HttpResponseRedirect('/jobseeker_profile/')
    else:
        var = tb_register.objects.all().filter(id=myid)
        return render(request, 'Jobseeker/jobseeker_edit_profile.html', {'var': var})


def jobseeker_apply(request):
    myid = request.session['id']
    if request.method == "POST":
        resume = request.FILES['img']
        jsr_id = tb_register.objects.get(id=myid)
        tb_resume(resume=resume, jobseeker_id=jsr_id, status='pending').save()
        return render(request, "Jobseeker/jobseeker_apply.html")
    else:
        apply = tb_resume.objects.all().filter(jobseeker_id=myid)
        return render(request, "Jobseeker/jobseeker_apply.html", {'apply': apply})
# _______________________________Guide_______________________________


def guide_home(request):
    return render(request, "Guide/guide_home.html")


def guide_profile(request):
    myid = request.session['id']
    var = tb_Guide.objects.all().filter(id=myid)
    return render(request, "Guide/guide_profile.html", {'var': var})


def guide_edit_profile(request):
    myid = request.session['id']
    if request.method == "POST":
        name = request.POST['name']
        email = request.POST['email']
        phone = request.POST['phone']
        pswd = request.POST['pswd']
        address = request.POST['address']
        tb_Guide.objects.all().filter(id=myid).update(
            Name=name, Email=email, Phone=phone, Pswd=pswd, Address=address)
        return HttpResponseRedirect('/guide_profile/')
    else:
        var = tb_Guide.objects.all().filter(id=myid)
        return render(request, 'Guide/guide_edit_profile.html', {'var': var})


def guide_add_package(request):
    myid = request.session['id']
    if request.method == "POST":
        package_name = request.POST['package_name']
        location = request.POST['location']
        days = request.POST['days']
        amount = request.POST['amount']
        decription = request.POST['decription']
        img = request.FILES['img']
        offers = request.POST['offers']
        guide_id = tb_Guide.objects.get(id=myid)
        tb_package(package_name=package_name, location=location, days=days,
                   amount=amount, decription=decription, img=img, offers=offers, guide_id=guide_id).save()
        return render(request, "Guide/guide_add_package.html")
    else:
        return render(request, "Guide/guide_add_package.html")


def guide_view_package(request):
    myid = request.session['id']
    var = tb_package.objects.all().filter(guide_id=myid)
    return render(request, "Guide/guide_view_package.html", {'var': var})


def guide_delete_package(request):
    ii = request.GET['id']
    tb_package.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/guide_view_package/')


def guide_edit_package(request):
    if request.method == "POST":
        package_name = request.POST['package_name']
        location = request.POST['location']
        days = request.POST['days']
        amount = request.POST['amount']
        decription = request.POST['decription']
        offers = request.POST['offers']
        idd = request.POST['ii']
        tb_package.objects.all().filter(id=idd).update(package_name=package_name,
                                                       location=location, days=days, amount=amount, decription=decription)
        return HttpResponseRedirect('/guide_view_package/')
    else:
        ii = request.GET['id']
        var = tb_package.objects.all().filter(id=ii)
        return render(request, 'Guide/guide_edit_package.html', {'var': var, 'ii': ii})


def guide_feedback(request):
    myid = request.session['id']
    chk = tb_Guide.objects.all().filter(id=myid)
    for x in chk:
        email = x.Email
    var = tb_feedback.objects.all().filter(guide=email)
    return render(request, 'Guide/guide_feedback.html', {'var': var})


def guide_view_booking(request):
    var = tb_booking.objects.all().filter(status='pending')
    var2 = tb_booking.objects.all().filter(status='approved')
    var3 = tb_booking.objects.all().filter(status='reject')
    return render(request, 'Guide/guide_view_booking.html', {'var': var, 'var2': var2, 'var3': var3})


def guide_approve_booking(request):
    ii = request.GET['id']
    var = tb_booking.objects.all().filter(id=ii).update(status='approved')
    return HttpResponseRedirect('/guide_view_booking/')


def guide_reject_booking(request):
    ii = request.GET['id']
    var = tb_booking.objects.all().filter(id=ii).update(status='reject')
    return HttpResponseRedirect('/guide_view_booking/')


def guide_view_payment(request):
    var = tb_booking.objects.all()
    return render(request, 'Guide/guide_view_payment.html', {'var': var})
# _______________________________User_______________________________


import logging

from django.shortcuts import render
from django.http import JsonResponse
from google.genai.errors import ServerError

from .gemini_helper import GeminiTripPlanner

logger = logging.getLogger(__name__)


def user_home(request):
    return render(request, "User/user_home.html")


def ai_trip_planner(request):
    return render(request, "User/ai_trip_planner.html")


def generate_trip_plan(request):

    if request.method != "POST":
        return JsonResponse({
            "status": False,
            "response": "Invalid Request"
        })

    destination = request.POST.get("destination")
    budget = request.POST.get("budget")
    days = request.POST.get("days")
    travellers = request.POST.get("travellers", "2")
    travel_type = request.POST.get("travel_type")

    interests_raw = request.POST.get("interests", "")
    interests = [i.strip() for i in interests_raw.split(",") if i.strip()]

    if not destination or not budget or not days:
        return JsonResponse({
            "status": False,
            "response": "Please complete all trip details."
        })

    try:

        planner = GeminiTripPlanner()

        result = planner.generate_trip(
            destination=destination,
            budget=budget,
            days=days,
            travellers=travellers,
            travel_type=travel_type,
            interests=", ".join(interests) if interests else "General sightseeing",
        )

        return JsonResponse({
            "status": True,
            "response": result
        })

    except ServerError:

        logger.exception("Gemini Server Error")

        return JsonResponse({
            "status": False,
            "response": "🤖 Gemini AI is currently busy. Please try again in a few seconds."
        })

    except RuntimeError as e:

        logger.exception("Runtime Error")

        return JsonResponse({
            "status": False,
            "response": str(e)
        })

    except Exception as e:

        logger.exception("Trip generation failed")

        return JsonResponse({
            "status": False,
            "response": f"Error: {str(e)}"
        })
def ai_trip_planner(request):
    return render(request, "User/ai_trip_planner.html")

def user_profile(request):
    myid = request.session['id']
    var = tb_register.objects.all().filter(id=myid)
    return render(request, "User/user_profile.html", {'var': var})


def user_edit_profile(request):
    myid = request.session['id']
    if request.method == "POST":
        name = request.POST['name']
        email = request.POST['email']
        phone = request.POST['phone']
        pswd = request.POST['pswd']
        address = request.POST['address']
        tb_register.objects.all().filter(id=myid).update(
            Name=name, Email=email, Phone=phone, Pswd=pswd, Address=address)
        return HttpResponseRedirect('/user_profile/')
    else:
        var = tb_register.objects.all().filter(id=myid)
        return render(request, 'User/user_edit_profile.html', {'var': var})


def user_feedback(request):
    myid = request.session['id']
    if request.method == "POST":
        feedback = request.POST['feedback']
        date = datetime.datetime.today()
        uid = tb_register.objects.get(id=myid)
        tb_feedback(feedback=feedback, date=date, user_id=uid).save()
        return render(request, "User/user_feedback.html")
    else:
        return render(request, "User/user_feedback.html")


def user_guide_feedback(request):
    myid = request.session['id']
    if request.method == "POST":
        feedback = request.POST['feedback']
        guide = request.POST['guide']
        date = datetime.date.today()
        uid = tb_register.objects.get(id=myid)
        tb_feedback(feedback=feedback, date=date,
                    user_id=uid, guide=guide).save()
        return render(request, 'User/user_guide_feedback.html')
    else:
        guide = tb_Guide.objects.all()
        return render(request, 'User/user_guide_feedback.html', {'guide': guide})


def user_view_doctor(request):
    myid = request.session['id']
    var = tb_doctorinfo.objects.all()
    return render(request, "User/user_view_doctor.html", {'var': var})


def user_view_hotel(request):
    myid = request.session['id']
    var = tb_hotelinfo.objects.all()
    return render(request, "User/user_view_hotel.html", {'var': var})


def user_view_package(request):
    myid = request.session['id']
    var = tb_package.objects.all()
    return render(request, "User/user_view_package.html", {'var': var})


def user_question(request):
    myid = request.session['id']
    if request.method == "POST":
        question = request.POST['question']
        date = datetime.datetime.today()
        uid = tb_register.objects.get(id=myid)
        tb_question(question=question, date=date,
                    user_id=uid, status='pending').save()
        return render(request, 'User/user_question.html')
    else:
        return render(request, 'User/user_question.html')


def user_view_reply(request):
    myid = request.session['id']
    var = tb_question.objects.all().filter(user_id=myid)
    return render(request, 'User/user_view_reply.html', {'var': var})


def user_add_blog(request):
    myid = request.session['id']
    if request.method == "POST":
        title = request.POST['title']
        img = request.FILES['img']
        description = request.POST['description']
        date = datetime.date.today()
        uid = tb_register.objects.get(id=myid)
        tb_blog(title=title, img=img, description=description,
                date=date, user_id=uid, status='pending').save()
        return render(request, 'User/user_add_blog.html')
    else:
        return render(request, 'User/user_add_blog.html')


def user_view_blog(request):
    myid = request.session['id']
    var = tb_blog.objects.all().filter(user_id=myid)
    return render(request, 'User/user_view_blog.html', {'var': var})


def user_view_all_blog(request):
    myid = request.session['id']
    var = tb_blog.objects.all()
    return render(request, 'User/user_view_all_blog.html', {'var': var})


def user_delete_blog(request):
    ii = request.GET['id']
    tb_blog.objects.all().filter(id=ii).delete()
    return HttpResponseRedirect('/user_view_blog/')


def user_edit_blog(request):
    myid = request.session['id']
    if request.method == "POST":
        title = request.POST['title']
        description = request.POST['description']
        idd = request.POST['ii']
        tb_blog.objects.all().filter(id=idd).update(
            title=title, description=description)
        return HttpResponseRedirect('/user_view_blog/')
    else:
        ii = request.GET['id']
        var = tb_blog.objects.all().filter(id=ii)
        return render(request, 'User/user_edit_blog.html', {'var': var, 'ii': ii})


def user_booking(request):
    myid = request.session['id']
    if request.method == "POST":
        trip_date = request.POST['trip_date']
        no_person = request.POST['no_person']
        date = datetime.date.today()
        idd = request.POST['ii']
        pid = tb_package.objects.get(id=idd)
        uid = tb_register.objects.get(id=myid)
        pack = tb_package.objects.all().filter(id=idd)
        for x in pack:
            price = x.amount
        tot_price = int(price)*int(no_person)
        tb_booking(date=date, trip_date=trip_date,
                   no_person=no_person, status='pending', tot_price=tot_price, user_id=uid, package_id=pid).save()
        # return render(request, 'User/user_booking.html')
        return HttpResponseRedirect('/payment/')
    else:
        ii = request.GET['id']
        return render(request, 'User/user_booking.html', {'ii': ii})


def payment(request):
    if request.method == "POST":
        return HttpResponseRedirect('/user_view_package/')
    else:
        return render(request, 'User/user_payment.html')


def user_booking_status(request):
    var = tb_booking.objects.all()
    return render(request, 'User/user_booking_status.html', {'var': var})
