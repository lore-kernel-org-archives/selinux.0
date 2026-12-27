Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383273;
	b=SZU8piQCx2CoJdy/9TlGRixa9ENy2Mm1F99cvSAWxbFqftljDH7asW1eJEyY8kLs6f5g
	 2EHzosqNsCQqNIvcQdi79ClOkjTGzwKp250R3lIMobl7TwTjOHjlZFUW2oKz8hBUrlK7V
	 TLK+6eF9iTbx8SAEdN3YoubhsDPZ5hCCSQUJNR/ojiQYV9/Mh31w9lCNZYflg0dmATjqk
	 Hd/ym7XYfK03MMpoUnYJTB/WGJsXFfLpsrVH1ri77t7TPtVMjE8sP1i8cQf9RmmPe3J2e
	 n3ECdU4GzMe8gCGhseYVS4uy6G19/i7pUT5BBxGgE9sI0xqxLeQLb2k3gs4L96/4ZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
	b=EFGuQTxHAg/wjqAo1gz7HgcecevksPaXFYju12Io/jTSUoR9usyAIn+B6yYPQllXc0+7
	 YturiwuMVYl9+ZJceWhPzMQzG5hWqpTzbaf0FIuO5HyRqzHwSVjZu7KEU3VFxSopl176P
	 gaSK+nilK0TtiME1PEy52mDRZzCC3YhyAA/SVPl/W+6/sIr0eH0Y2A+gfoezZ8Oa7ifzk
	 ROMJjIsdvwda+JheGOD0Q6Rp/p9jpCZmJ4OjL+hD86Qhf8pYbAOBZak89S8oAQgrmLD7d
	 uYCfgnKeWa+dY4rwQyIsufmTjNjHf0w5X/GUkY16AWeviDlhshBHxE5Czk34sxoamCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVSZjNHI;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C38606A32D
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVSZjNHI
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952e66f8555so568544085a.1
        for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 06:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383272; x=1798988072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
        b=qVSZjNHIk334carKAy5ZNnC0bX8tchYkLohdyID4TWY1s3fqxUAKXM2b9JXeraP9Cl
         UwmytO2zRlkp1GZX6fyGKDT7zZ8/WjPRJ7TFTEaKB3PbRwScVmB4NV9XcYnBeRGkv0yx
         kK3np2Ohy7u2XOMr7SMudIpFp75mrcCZP48L93ri2zCKjuoP6T6j3tWlxnTT/ylwDaWZ
         0Nj3zVVg8v+HtzIZ3KByuz0flvxe6q6vtZ5ZmHzFnvFgkN8UjUwztRunQmFraF4wWD+9
         RWExMhxokD9hHRLREbydZKTOfwR2oOQ5Uui44baE5+O0DqHuZAgbKyMW2wFLO5x9P0S4
         5hZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383272; x=1798988072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t2e1scG5JYPqLPKFOVIoYs1S5eK2/A932RpGRvXVVvs=;
        b=ut2w0FM9T8XXuYJ9OTU43MBNcVKZnsDJcqb6sopfWWvyLqCW9r0L6bCr/pNxo1d70O
         R+wwysFqmSPye1T7LUflKjFj2cEIKhCRkMIXX+oGY7b1ZyELl3z/Gjh2BTYsQql9XvjV
         mMvLzyGTaB6M+pMZVjUbiJJ7TIFiH/l4Z28iHevA9N5EXm+oMI/6AwI2lvXVCCCRoU3s
         sbanhehFqX3J0kf6mUG+wcBc1ZNTZDOWFoq+KjFelC6+XEaWF+VT00o5nv8NOcpsDEas
         0uqiOP5JWMRFI/dDhlD4G/ivUgTEqtz44vCFucLd5kmEy0hDoPgRdO1IBh+deUP/lw1O
         tfcg==
X-Forwarded-Encrypted: i=1; AL+hErGy+o48dHBvnc8YOk4b/Nnd6d3ld8Oc7VmJr5wV/ZgaAOBx0UcPlviv2vYLwZhRROxu2Cp2MTTF@vger.kernel.org
X-Gm-Message-State: AB4q+uFDkRvJFp0toFSNY+UWgAXxhxv/kDkGL6ppFSRPmSoB1L9B392M
	JAYybWNQ+Kph3M6pJans4UuR5/jtot76p7ycmLmM45f9TG4diWVZ5D69
X-Gm-Gg: AZFdTZdZbsnUeqhffd+0rhVqpF2ayhnv6GFLUyhnpDSrU3zISp2mUp/ftrj+IW2B0RM
	1lM/Qv2ZV5K9PkrbMCqLWd3OHRoS9/4oxM3aUcjqGbNWjg5F7CCF7qG68QzoYGcHDZIxIzEfFyl
	3eui2Uux79lTzZKSa7vojGo+cxYBoMreNfg1gFnmwotUMzxuQyE+IvKXLg27n+SqCXC/cjMIlmA
	LIXHGnoQSdDJHRFT15pEEQbdR6WOARUiYtd53LvK+8JSt5KlARNSdPK4vryl8a/G3Ph5ov4jtvU
	OsdJ8JYF0Bf7hRqOxtSVsEqRYttVUFl+0LVJAhuElbwgEDwfwrkRTVIX7poFMdSMPM/rpDRQvKE
	pk/XFQNTQIRWkZBtnnqHWD1drlHkM08g/QS5WEeYQOBb84m70uNDEHwk42p2j1ywtet+NXe+tc7
	ep6fhwAQRZCOuZHdEcvARxrUa+03O9QN5tKTzs7qZfiHxPQGNvt52efcVk5LfmfOvS5+VzBSE0e
	uZTxQy8kkjFtTHsJRkiNmhf6zG2khkr2KdGFkM9Qb+rEAKl+shfD+92x/08bbJ/dJag5oQI+8BR
	P5uTio6dcRGAs1YFGK1w47NbDKxqNclF7GTkbUp6Vjgqxy7kKbP21nRo9yj9or+HbPk8eLdA8ZK
	yzPLL594UUmdTgDsOQFvt29cdbN4vNZlEFRfeE6jhR93j9P9gO/uc5WFqNQUf0PDQ6ADR+9JN
X-Received: by 2002:a05:620a:4495:b0:94c:978e:6771 with SMTP id af79cd13be357-955a2ef33f4mr3291938185a.41.1798383272258;
        Sun, 27 Dec 2026 06:54:32 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:31 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	selinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [RFC PATCH 1/4] kernfs: add lazy directories
Date: Sun, 27 Dec 2026 09:54:26 -0500
Message-ID: <20261227145429.71634-2-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145429.71634-1-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Every file in kernfs has a kernfs_node, 136 bytes plus its name and its
slot in the IDR, from the moment it is created, used or not. Most files
in sysfs never are: after booting Debian 13 on arm64 with the
devicetree of a phone, none of the 17659 files of its properties had
been looked up, and only the directory of the root node, with 7 of
them, had been listed.

Let the owner of a directory create its files when they are needed.
kernfs_enable_lazy_dir() marks a directory. For a name that is not
found there, kernfs_iop_lookup() calls the new
kernfs_syscall_ops.lazy_lookup() and looks again. Before the directory
is listed, kernfs_fop_readdir() calls .lazy_populate(). Both create
files with the usual functions, and are called with an active reference
on the directory and without kernfs_rwsem. Files that were created
stay.

When the owner gets a file that it did not have before, it calls
kernfs_invalidate_lazy_dir(), which bumps the revision of the directory
so that the negative dentries go. For the same reason a dentry gets the
revision from before lazy_lookup() was called: a negative dentry is
stale then if the directory was invalidated during the call.
kernfs_set_rev() has no user left.

Directories without the mark see no change. KERNFS_LAZY_DIR takes the
last free bit of kernfs_node.flags.

With the property files of the devicetree made lazy through sysfs, the
tree of an SM8550 phone takes 2712 KiB less after boot.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/kernfs/dir.c             | 89 ++++++++++++++++++++++++++++++++++++-
 fs/kernfs/kernfs-internal.h |  6 ---
 include/linux/kernfs.h      | 10 +++++
 3 files changed, 98 insertions(+), 7 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 53b508b19..ebfd7e154 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1240,6 +1240,69 @@ const struct dentry_operations kernfs_dops = {
 	.d_revalidate	= kernfs_dop_revalidate,
 };
 
+/**
+ * kernfs_invalidate_lazy_dir - make the negative dentries of a directory stale
+ * @kn: the directory
+ *
+ * To be called when &kernfs_syscall_ops.lazy_lookup would create a file for a
+ * name that it has been asked for in vain before.
+ */
+void kernfs_invalidate_lazy_dir(struct kernfs_node *kn)
+{
+	struct kernfs_root *root = kernfs_root(kn);
+
+	down_write(&root->kernfs_rwsem);
+	kernfs_inc_rev(kn);
+	up_write(&root->kernfs_rwsem);
+}
+
+/**
+ * kernfs_enable_lazy_dir - make a directory a lazy one
+ * @kn: the directory
+ *
+ * From now on &kernfs_syscall_ops.lazy_lookup is asked for the names that are
+ * not found in @kn, and &kernfs_syscall_ops.lazy_populate is called before
+ * @kn is listed. Both are called with an active reference on @kn and without
+ * kernfs locks, and create the files with the usual functions. An error fails
+ * the lookup or the listing; that there is no such file is not an error.
+ */
+void kernfs_enable_lazy_dir(struct kernfs_node *kn)
+{
+	struct kernfs_root *root = kernfs_root(kn);
+
+	down_write(&root->kernfs_rwsem);
+	WRITE_ONCE(kn->flags, kn->flags | KERNFS_LAZY_DIR);
+	kernfs_inc_rev(kn);
+	up_write(&root->kernfs_rwsem);
+}
+
+static int kernfs_lazy_lookup(struct kernfs_node *parent, const char *name)
+{
+	struct kernfs_syscall_ops *scops = kernfs_root(parent)->syscall_ops;
+	int ret;
+
+	/* a directory that is being removed has no files to create */
+	if (!scops || !scops->lazy_lookup || !kernfs_get_active(parent))
+		return 0;
+
+	ret = scops->lazy_lookup(parent, name);
+	kernfs_put_active(parent);
+	return ret;
+}
+
+static int kernfs_lazy_populate(struct kernfs_node *parent)
+{
+	struct kernfs_syscall_ops *scops = kernfs_root(parent)->syscall_ops;
+	int ret;
+
+	if (!scops || !scops->lazy_populate || !kernfs_get_active(parent))
+		return 0;
+
+	ret = scops->lazy_populate(parent);
+	kernfs_put_active(parent);
+	return ret;
+}
+
 static struct dentry *kernfs_iop_lookup(struct inode *dir,
 					struct dentry *dentry,
 					unsigned int flags)
@@ -1249,6 +1312,7 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 	struct kernfs_root *root;
 	struct inode *inode = NULL, *new;
 	const struct ns_common *ns = NULL;
+	unsigned long rev;
 
 	/* allocate outside kernfs_rwsem, see kernfs_get_inode_locked() */
 	new = new_inode(dir->i_sb);
@@ -1259,6 +1323,19 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 		ns = kernfs_info(dir->i_sb)->ns;
 
 	kn = kernfs_find_ns(parent, dentry->d_name.name, ns);
+	rev = READ_ONCE(parent->dir.rev);
+	if (!kn && (parent->flags & KERNFS_LAZY_DIR)) {
+		int ret;
+
+		up_read(&root->kernfs_rwsem);
+		ret = kernfs_lazy_lookup(parent, dentry->d_name.name);
+		if (ret) {
+			iput(new);
+			return ERR_PTR(ret);
+		}
+		down_read(&root->kernfs_rwsem);
+		kn = kernfs_find_ns(parent, dentry->d_name.name, ns);
+	}
 	/* attach dentry and inode */
 	if (kn) {
 		/* Inactive nodes are invisible to the VFS so don't
@@ -1281,9 +1358,11 @@ static struct dentry *kernfs_iop_lookup(struct inode *dir,
 	 * The negative dentry can be created in kernfs_iop_lookup()
 	 * or transforms from positive dentry in dentry_unlink_inode()
 	 * called from vfs_rmdir().
+	 * It gets the revision from before a lazy lookup, so that it is
+	 * stale if the directory was invalidated during that.
 	 */
 	if (!IS_ERR(inode))
-		kernfs_set_rev(parent, dentry);
+		WRITE_ONCE(dentry->d_time, rev);
 	up_read(&root->kernfs_rwsem);
 	iput(new);
 
@@ -2078,6 +2157,14 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 			return -ENOMEM;
 	}
 
+	if ((READ_ONCE(parent->flags) & KERNFS_LAZY_DIR) &&
+	    ctx->pos < INT_MAX) {
+		int ret = kernfs_lazy_populate(parent);
+
+		if (ret)
+			return ret;
+	}
+
 	root = kernfs_root(parent);
 	down_read(&root->kernfs_rwsem);
 
diff --git a/fs/kernfs/kernfs-internal.h b/fs/kernfs/kernfs-internal.h
index 9bba1fc8a..03075b96b 100644
--- a/fs/kernfs/kernfs-internal.h
+++ b/fs/kernfs/kernfs-internal.h
@@ -152,12 +152,6 @@ static inline struct kernfs_node *kernfs_dentry_node(struct dentry *dentry)
 	return d_inode(dentry)->i_private;
 }
 
-static inline void kernfs_set_rev(struct kernfs_node *parent,
-				  struct dentry *dentry)
-{
-	WRITE_ONCE(dentry->d_time, READ_ONCE(parent->dir.rev));
-}
-
 static inline void kernfs_inc_rev(struct kernfs_node *parent)
 {
 	lockdep_assert_held_write(&parent->dir.root->kernfs_rwsem);
diff --git a/include/linux/kernfs.h b/include/linux/kernfs.h
index 2a7d69991..24b5b701f 100644
--- a/include/linux/kernfs.h
+++ b/include/linux/kernfs.h
@@ -118,6 +118,7 @@ enum kernfs_node_flag {
 	KERNFS_EMPTY_DIR	= 0x1000,
 	KERNFS_HAS_RELEASE	= 0x2000,
 	KERNFS_REMOVING		= 0x4000,
+	KERNFS_LAZY_DIR		= 0x8000,
 };
 
 /* @flags for kernfs_create_root() */
@@ -253,6 +254,9 @@ struct kernfs_syscall_ops {
 		      const char *new_name);
 	int (*show_path)(struct seq_file *sf, struct kernfs_node *kn,
 			 struct kernfs_root *root);
+
+	int (*lazy_lookup)(struct kernfs_node *parent, const char *name);
+	int (*lazy_populate)(struct kernfs_node *parent);
 };
 
 struct kernfs_node *kernfs_root_to_node(struct kernfs_root *root);
@@ -459,6 +463,8 @@ struct kernfs_node *kernfs_create_link(struct kernfs_node *parent,
 void kernfs_activate(struct kernfs_node *kn);
 void kernfs_show(struct kernfs_node *kn, bool show);
 void kernfs_remove(struct kernfs_node *kn);
+void kernfs_enable_lazy_dir(struct kernfs_node *kn);
+void kernfs_invalidate_lazy_dir(struct kernfs_node *kn);
 void kernfs_break_active_protection(struct kernfs_node *kn);
 void kernfs_unbreak_active_protection(struct kernfs_node *kn);
 bool kernfs_remove_self(struct kernfs_node *kn);
@@ -563,6 +569,10 @@ static inline void kernfs_activate(struct kernfs_node *kn) { }
 
 static inline void kernfs_remove(struct kernfs_node *kn) { }
 
+static inline void kernfs_enable_lazy_dir(struct kernfs_node *kn) { }
+
+static inline void kernfs_invalidate_lazy_dir(struct kernfs_node *kn) { }
+
 static inline bool kernfs_remove_self(struct kernfs_node *kn)
 { return false; }
 
-- 
2.47.3

