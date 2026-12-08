using DevExpress.CodeParser;
using DevExpress.XtraBars;
using DevExpress.XtraRichEdit.Model.History;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;
using Test.DB;

namespace Test
{
    public partial class Test : DevExpress.XtraBars.Ribbon.RibbonForm
    {
        public Test()
        {
            InitializeComponent();
        }
        public Form CheckForm(Type ftype)
        {
            foreach (Form f in this.MdiChildren)
            {
                if (f.GetType() == ftype)
                {
                    return f;
                }
            }
            return null;
        }



        private void btnDangNhap_Click(object sender, EventArgs e)
        {
            Form f = new Frm_changePass();
            f.ShowDialog();

        }

        private void simpleButton1_Click(object sender, EventArgs e)
        {
            DBUntils.TestConnection();
        }

        private void Test_Load(object sender, EventArgs e)
        {

            btnDangNhapMain.Text = Constain.fullName;
            if (Constain.roleId == 1)
            {
                rbADMIN.Visible = true;
                rbKho.Visible = true;
            }

        }

        private void btnAdmin_ItemClick(object sender, ItemClickEventArgs e)
        {
            Form frm = CheckForm(typeof(Frm_ListUser));
            if (frm == null)
            {
                Frm_ListUser f = new Frm_ListUser();
                f.MdiParent = this;
                f.Show();
            }
            else { frm.Activate(); }

        }

        private void btnClose_ItemClick(object sender, ItemClickEventArgs e)
        {
            Application.Exit();
        }

        private void Test_FormClosed(object sender, FormClosedEventArgs e)
        {
            Application.Exit();
        }
    }
}