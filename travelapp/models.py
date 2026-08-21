from django.db import models

# Create your models here.


class tb_register(models.Model):
    Name = models.CharField(max_length=100, default='')
    Email = models.CharField(max_length=100, default='')
    Pswd = models.CharField(max_length=100, default='')
    Phone = models.CharField(max_length=100, default='')
    Address = models.CharField(max_length=500, default='')
    Utype = models.CharField(max_length=100, default='')


class tb_admin(models.Model):
    Email = models.CharField(max_length=100, default='')
    Pswd = models.CharField(max_length=100, default='')


class tb_category(models.Model):
    category = models.CharField(max_length=100, default='')
    location = models.CharField(max_length=100, default='')
    decription = models.CharField(max_length=500, default='')
    img = models.ImageField(upload_to='images/', default='')


class tb_Guide(models.Model):
    Name = models.CharField(max_length=100, default='')
    Email = models.CharField(max_length=100, default='')
    Pswd = models.CharField(max_length=100, default='')
    Phone = models.CharField(max_length=100, default='')
    Address = models.CharField(max_length=500, default='')
    status = models.CharField(max_length=100, default='')


class tb_doctorinfo(models.Model):
    doctor_name = models.CharField(max_length=100, default='')
    department = models.CharField(max_length=100, default='')
    doctor_phone = models.CharField(max_length=100, default='')
    hospital_name = models.CharField(max_length=100, default='')
    hospital_phone = models.CharField(max_length=500, default='')
    hospital_addr = models.CharField(max_length=100, default='')
    status = models.CharField(max_length=100, default='')


class tb_hotelinfo(models.Model):
    hotel_name = models.CharField(max_length=100, default='')
    hotel_addr = models.CharField(max_length=100, default='')
    hotel_phone = models.CharField(max_length=100, default='')
    hotel_country = models.CharField(max_length=100, default='')
    hotel_state = models.CharField(max_length=500, default='')
    hotel_email = models.CharField(max_length=500, default='')
    hotel_website = models.CharField(max_length=500, default='')
    status = models.CharField(max_length=100, default='')


class tb_resume(models.Model):
    jobseeker_id = models.ForeignKey(
        tb_register, on_delete=models.CASCADE, blank=True, null=True)
    resume = models.ImageField(upload_to='resume/', default='')
    status = models.CharField(max_length=100, default='')


class tb_package(models.Model): 
    package_name = models.CharField(max_length=100, default='')
    location = models.CharField(max_length=100, default='')
    days = models.CharField(max_length=100, default='')
    amount = models.CharField(max_length=100, default='')
    decription = models.CharField(max_length=500, default='')
    img = models.ImageField(upload_to='package/', default='')
    offers = models.CharField(max_length=500, default='')
    guide_id = models.ForeignKey(
        tb_Guide, on_delete=models.CASCADE, blank=True, null=True)


class tb_feedback(models.Model):
    user_id = models.ForeignKey(
        tb_register, on_delete=models.CASCADE, blank=True, null=True)
    feedback = models.CharField(max_length=100, default='')
    date = models.CharField(max_length=100, default='')
    guide = models.CharField(max_length=100, default='')


class tb_question(models.Model):
    user_id = models.ForeignKey(
        tb_register, on_delete=models.CASCADE, blank=True, null=True)
    question = models.CharField(max_length=500, default='')
    date = models.CharField(max_length=100, default='')
    reply = models.CharField(max_length=100, default='')
    status = models.CharField(max_length=100, default='')


class tb_blog(models.Model):
    user_id = models.ForeignKey(
        tb_register, on_delete=models.CASCADE, blank=True, null=True)
    img = models.ImageField(upload_to='blog/', default='')
    title = models.CharField(max_length=100, default='')
    date = models.CharField(max_length=100, default='')
    description = models.CharField(max_length=500, default='')
    status = models.CharField(max_length=100, default='')


class tb_contact(models.Model):
    name = models.CharField(max_length=100, default='')
    email = models.CharField(max_length=100, default='')
    sub = models.CharField(max_length=100, default='')
    msg = models.CharField(max_length=500, default='')
    date = models.CharField(max_length=100, default='')


class tb_booking(models.Model):
    user_id = models.ForeignKey(
        tb_register, on_delete=models.CASCADE, blank=True, null=True)
    package_id = models.ForeignKey(
        tb_package, on_delete=models.CASCADE, blank=True, null=True)
    date = models.CharField(max_length=100, default='')
    trip_date = models.CharField(max_length=100, default='')
    tot_price = models.CharField(max_length=100, default='')
    no_person = models.CharField(max_length=100, default='')
    status = models.CharField(max_length=100, default='')
