from flask import *

from database import *

admin=Blueprint('admin',__name__)

@admin.route('/adminhome')
def adminhome():
    if 'log' in session:
        response = make_response(render_template("admin.html"))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response


@admin.route('/admin_view_user',methods=['post','get'])
def admin_view_user():
    if 'log' in session:
        data={}
        qry="select * from user"
        res=select(qry)
        if res:
            data['view']=res 
        response = make_response(render_template("admin_view_user.html",data=data))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response

@admin.route('/admin_view_complaint',methods=['post','get'])
def admin_view_complaint():
    if 'log' in session:
        data={}
        qry="select * from complaint"
        res=select(qry)
        if res:
            data['view']=res    
        response = make_response(render_template("admin_view_complaint.html",data=data))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response

    
@admin.route('/reply',methods=['get','post'])
def reply():
    if 'log' in session:
        if 'submit' in request.form:
            id=request.args['id']
            reply=request.form['reply']
            qry="update complaint set reply='%s' where complaint_id='%s'"%(reply,id)
            update(qry)
            return redirect(url_for('admin.admin_view_complaint'))
        response = make_response(render_template("reply.html"))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response

@admin.route('/notification',methods=['get','post'])
def notification():
    if 'log' in session:
        if 'submit' in request.form:
            title=request.form['title']
            description=request.form['description']
            qry="insert into notification values(null,'%s','%s',now())"%(title,description)
            insert(qry)
            return '''<script>alert("Submitted Successfully");window.location="/adminhome"</script>'''
        
        response = make_response(render_template("notification.html"))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response

@admin.route('/manage_roles',methods=['post','get'])
def manage_roles():
    if 'log' in session:
        data={}
        qry="select * from roles"
        res=select(qry)
        if res:
            data['view']=res

        if 'submit' in request.form:
            role=request.form['role']
            qry="insert into roles values(null,'%s')"%(role)
            insert(qry)
            return '''<script>alert("Added Successfully");window.location="/manage_roles"</script>'''

            return redirect(url_for('admin.manage_roles'))

        if 'action' in request.args:
            action=request.args['action']
            role_id=request.args['id']
        else:
            action=None
        
        if action=='update':
            qry2="select * from roles where role_id='%s'"%(role_id)
            res1=select(qry2)
            data['up']=res1

        if 'update' in request.form:
            role_name=request.form['role_name']
            qry3="update roles set role_name='%s' where role_id='%s'"%(role_name,role_id)
            update(qry3)
            return redirect(url_for('admin.manage_roles'))
            
        if action == 'delete':
            qry4="delete from roles where role_id='%s'"%(role_id)
            delete(qry4)
            return "<script>alert('success');window.location='/manage_roles'</script>"

        response = make_response(render_template("manage_roles.html",data=data))
    else:
        response = make_response("""
            <script>
                alert('You have to login again');
                window.location.href = '/';
            </script>
        """)
    
    # Set headers to prevent caching
    response.headers['Cache-Control'] = 'no-cache, no-store, must-revalidate'
    response.headers['Pragma'] = 'no-cache'
    response.headers['Expires'] = '0'
    
    return response 