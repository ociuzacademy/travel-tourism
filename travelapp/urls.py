from django.contrib import admin
from django.urls import path
from .import views
from django.conf import settings
from django.conf.urls.static import static

urlpatterns = [
    path('', views.index1),
    path('register/', views.register),
    path('login/', views.login),
    # path('index/', views.index),
    path('about/', views.about),
    path('contact/', views.contact),
    path('job_seeker_register/', views.job_seeker_register),
    path('logout/', views.logout),

    path('admin_home/', views.admin_home),
    path('admin_add_category/', views.admin_add_category),
    path('admin_view_category/', views.admin_view_category),
    path('admin_view_user/', views.admin_view_user),
    path('admin_add_guide/', views.admin_add_guide),
    path('admin_view_guide/', views.admin_view_guide),
    path('admin_delete_guide/', views.admin_delete_guide),
    path('admin_add_doctor/', views.admin_add_doctor),
    path('admin_view_doctor/', views.admin_view_doctor),
    path('admin_delete_doctor/', views.admin_delete_doctor),
    path('admin_add_hotel/', views.admin_add_hotel),
    path('admin_view_hotel/', views.admin_view_hotel),
    path('admin_delete_hotel/', views.admin_delete_hotel),
    path('admin_delete_category/', views.admin_delete_category),
    path('admin_view_feedback/', views.admin_view_feedback),
    path('admin_view_questions/', views.admin_view_questions),
    path('admin_reply/', views.admin_reply),
    path('admin_view_recruitment/', views.admin_view_recruitment),
    path('admin_view_blog/', views.admin_view_blog),
    path('admin_delete_blog/', views.admin_delete_blog),
    path('admin_view_enquiry/', views.admin_view_enquiry),
    path('admin_view_booking/', views.admin_view_booking),


    path('jobseeker_home/', views.jobseeker_home),
    path('jobseeker_profile/', views.jobseeker_profile),
    path('jobseeker_edit_profile/', views.jobseeker_edit_profile),
    path('jobseeker_apply/', views.jobseeker_apply),

    path('guide_home/', views.guide_home),
    path('guide_profile/', views.guide_profile),
    path('guide_add_package/', views.guide_add_package),
    path('guide_view_package/', views.guide_view_package),
    path('guide_edit_profile/', views.guide_edit_profile),
    path('guide_delete_package/', views.guide_delete_package),
    path('guide_edit_package/', views.guide_edit_package),
    path('guide_feedback/', views.guide_feedback),
    path('guide_view_booking/', views.guide_view_booking),
    path('guide_approve_booking/', views.guide_approve_booking),
    path('guide_reject_booking/', views.guide_reject_booking),
    path('guide_view_payment/', views.guide_view_payment),




    path('user_home/', views.user_home),
    path("ai-trip-planner/", views.ai_trip_planner, name="ai_trip_planner"),
    path("generate-trip-plan/",views.generate_trip_plan,name="generate_trip_plan"),
    path('user_profile/', views.user_profile),
    path('user_edit_profile/', views.user_edit_profile),
    path('user_feedback/', views.user_feedback),
    path('user_view_doctor/', views.user_view_doctor),
    path('user_view_hotel/', views.user_view_hotel),
    path('user_view_package/', views.user_view_package),
    path('user_question/', views.user_question),
    path('user_view_reply/', views.user_view_reply),
    path('user_add_blog/', views.user_add_blog),
    path('user_view_blog/', views.user_view_blog),
    path('user_view_all_blog/', views.user_view_all_blog),
    path('user_delete_blog/', views.user_delete_blog),
    path('user_edit_blog/', views.user_edit_blog),
    path('user_guide_feedback/', views.user_guide_feedback),
    path('user_booking/', views.user_booking),
    path('user_booking_status/', views.user_booking_status),
    path('payment/', views.payment),





]
if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL,
                          document_root=settings.MEDIA_ROOT)
    urlpatterns += static(settings.STATIC_URL,
                          document_root=settings.STATIC_ROOT)
