from flask import *
from database import *
import os
import uuid
from face_model import *


public=Blueprint('public',__name__)

@public.route('/')
def home():
    return render_template("home.html")


@public.route('/logout')
def logout():
    session.clear()
    response = make_response(redirect(url_for('public.home')))
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    return response



@public.route('/login',methods=['post','get'])
def login():
    if 'login' in request.form:
        u=request.form['username']
        p=request.form['password']

        a="select * from login where username='%s' and password='%s'"%(u,p)
        res=select(a)

        if res:
            session['log']=res[0]['login_id']

            if res[0]['usertype']=='admin':
                return redirect(url_for("admin.adminhome"))
            elif res[0]['usertype']=='user':
                qry="select * from user where login_id='%s'"%(session['log'])
                res1=select(qry)
                if res1:
                    session['user']=res1[0]['user_id']
                return redirect(url_for("user.userhome"))
        else:
            return '''<script>alert("Invalid User");window.location="/login"</script>'''

        

    return render_template("login.html")

@public.route('/user', methods=['post','get'])
def user():
    if 'register' in request.form:
        fn=request.form['fname']
        ln=request.form['lname']
        pl=request.form['place']
        h=request.form['phone']
        e=request.form['email']
        qualification=request.form['q']

        u=request.form['username']
        p=request.form['password']

        # qq="SELECT * FROM `login`  WHERE `username`='%s'"%(u)
        # res=select(qq)
        # print(res)
        # if res:
        #     return redirect(url_for("public.user"))
        # else:
        a="insert into login values(null,'%s','%s','user')"%(u,p)
        id=insert(a)
        b="insert into user values(null,'%s','%s','%s','%s','%s','%s','%s')"%(id,fn,ln,pl,h,e,qualification)
        reg=insert(b)

        pid=str(reg)
        isFile = os.path.isdir("static/trainimages/"+pid)  
        print(isFile)
        if(isFile==False):
            os.mkdir('static\\trainimages\\'+pid)
        image1=request.files['img1']
        path="static/trainimages/"+pid+"/"+str(uuid.uuid4())+image1.filename
        image1.save(path)

        image2=request.files['img2']
        path="static/trainimages/"+pid+"/"+str(uuid.uuid4())+image2.filename
        image2.save(path)

        image3=request.files['img3']
        path="static/trainimages/"+pid+"/"+str(uuid.uuid4())+image3.filename
        image3.save(path)
        enf("static/trainimages/")
       
        flash('Added successfully...')
        return '''<script>alert("Registered Successfully");window.location="/login"</script>'''
        # return redirect(url_for("public.login"))



    return render_template("user.html")