Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383274;
	b=kqDikGsh338uCXpnZ4nyAaSCNRlRrqRutNnGMbpGuZyHn8Hp9uX+EmzHm4VIjyG4c68M
	 dNZezFbdtEkmvoymjqAuttS4tDIis2Eurwvwh2RDz9UBXgAKJx/vp8DNW9eex94SxQJC8
	 ESqfCnYn+1IjCBW+I04ttgFMHc9MuI3J5ubxQC2JPOT3TpHsDdpsayt+NaGoVwEDGyDPZ
	 n5Qb7jY48VQOiTqyECD3Fj11bXUYQgUYwEkQQSPJgANcj/vUsdbFvAmCHMKHZbeglP40e
	 paYSTYEB08z+n6W4AnpZjAwpknzU8H7rV35yGKjWPKtxPa3B3emI/IB3F+ngD/w+5Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8WPamS0poMMGQiTYuP3DWhZmpW/AiMRkl8vGek0DVx8=;
	b=t5qSLg4RptAjzbWEFvsRxM7dvKX/fuWdPwnLZ5jHs0qV21jyCSmUD3X0fs0R5lL14ybA
	 PCqZ4dnWNAs+1HFalt+lKql9IJZ5YPHYulWqSog0kSWr+M5du7yTdSM4JC/zrQ2tQYJHm
	 Sfg5O+NBk5QlfpdBRGT3RQISRUEk1CHZdfe/U8LMIPh3zcprjlwgorx6GNa7c4pXJWG6M
	 4P/ItGQc8TKNZ3bvXWATTxER8YEjkuqs0DI2MTHpLPlGY0xEnSKibsWnYHMrjW46AqPt9
	 fHijUnzAywKdmzz6+YuwIpheOOxgUdAKZF4SqdJRQakG3yP2Zgh1M7BXwUk5Z0xOW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hFCS4B/6";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCDB606A682
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 14:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCDB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFCS4B/6
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0361b7cfso463769585a.3
        for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 06:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383273; x=1798988073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8WPamS0poMMGQiTYuP3DWhZmpW/AiMRkl8vGek0DVx8=;
        b=hFCS4B/6YxMRcIshu+NyKEDvT8fQbkJLHaIQMr0ZTGdIFW1WHw2jrF4byQaRMEJMvt
         LKvnRccp1WOtICGuNVYqnHsidSQIYRQrXVVXzjeqGdFFQh4VJiVksyZiF2bHQVxiwAX/
         fq2b2erbgoq661/d2zetcDFfkLSysgP2GEQfQ+mJ09ownhHCMczhoUiRh4B7aG6HA0nT
         wVVNrwnNfK2867GXLnIVD1MMfutNMe3icPR+m8c5jdyBX4eqmZA89vJtOHqbWj9KlsAV
         dT/hzI7w0ttDPpmdchQ1Yb3enTY2a15e9ivOLQpWmHT9BnapMiaGLCXuRheexF6T394t
         YKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383273; x=1798988073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8WPamS0poMMGQiTYuP3DWhZmpW/AiMRkl8vGek0DVx8=;
        b=KS1+888pTxtVyKL2WURFZ1sHVMzm8OKm/vy1Tlwld/MWj1fc6NoQqdC/FVAMjblAtd
         rofTLEm+13sLwRIhydVCUhkOuu51J/MDgrD1RZ162mRSkMNeC7D6q9iXYAlR+gXhi+Gl
         h23hazMqF6wVydUG3uCPku1MxHppBuKHhsjfV92/rGg0GcqKYtgCgG8wvuYLDYmuddRZ
         U0YUBpJk9+Lgc85LISxfm9sYe+hooFPS8ex20ctz7htf8xLMQsJUGMrxToQoaUGa1EyW
         ZnFDEnd1jGDO1vamH3YFVwxNPHyrh7V9tz3R2S7/RZ3hjdaxoYgyYvFxXqokIXtce6Cp
         vbQg==
X-Forwarded-Encrypted: i=1; AL+hErE8JNql5rtMufGmF3j+srPBzu20JaIb2oZ5tYaMMGnlDVt+uVO+RYZrOXOCa1CIy+tMa+s9EkIE@vger.kernel.org
X-Gm-Message-State: AB4q+uH3kMj6Kj2oGLr5VdrAHdLfle9g0UCbBRUCa3oYkgS0NnpnW925
	bEhQMb/J9GKwjEnfCRPhK+Gc4MVYBMeDmPt1mnuQhvVew5ucrb+U83/S
X-Gm-Gg: AZFdTZcNNHMHFRevOjtDSV422fXkIY02qNCKETn59WZJBxQMYDravcDfty6dGusO5au
	VdoWkzb3kSLHA152LZKzl7q9RUMkJOZLAp8xL01hWHQ8B/dgPOvMLLn1xY50AdK2mAOcqJuJB+r
	Jr8yf4bDv2fUEp0CJKJfTwZ5RW3s+GXEZc0x4ODHeoEPRLBxmRY0qoOYt/bj8phkWY9ueQ3Ngmk
	DboZybvMR6rjfOBD264mFnL3karD2k/wqJZHrzrwUVDlRDAyEA6E/2/UoG4YiyfPGlnXrXVETvI
	syEwBV7dMxLxEO9k8E5fID2zYgiw4Ashy5wMqWeF8EQM+8Vdhwpy6GZMbRVjha9Tm1dBcCIh5gw
	TrUHoHQ23oA0plk+wzs6XRgDYj98wkCj17+nSd3hD3UbN0/Qhe8uw/I2I1zWtrGDap4FYIfHzva
	zAO8ELLLkbwf7lpJH8uBb5MSHzvbi+woQTerD/PHTsXcvmXYVcFc/g9Hi+q6CsSNAfgAu903CZC
	tQPAVBbAwfMdTp7tI781afMoF2KEbiaW5y7H8YaS9rrCPp0N+ESn69zG4tEmn8RLOZb5tHHjS7x
	0fUfOrggzFResFNgGm4IbR2WHBn8hKANhJjA6QZEWHhyuqkDE4pnGz+fW5T1NrlEymLSpkKNPf/
	Lx3YeAoyP7k5Ctx4L/HHI5ol8NjzmFeFaXA5qnySI3FaMhoFsOVU=
X-Received: by 2002:a05:620a:1714:b0:94c:98ae:1422 with SMTP id af79cd13be357-9562a6c6034mr3116381985a.14.1798383273144;
        Sun, 27 Dec 2026 06:54:33 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9526c2bca86sm1892317285a.14.2026.12.27.06.54.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:54:32 -0800 (PST)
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
Subject: [RFC PATCH 2/4] sysfs: add lazy private binary files
Date: Sun, 27 Dec 2026 09:54:27 -0500
Message-ID: <20261227145429.71634-3-zhangfeionline@gmail.com>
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

Let an object have private binary files that are created only when
they are used, with the lazy directories of kernfs.

An object type that sets priv_bin_ops->lookup() and ->populate() gets a
lazy directory. lookup() is called for a name that is not there,
populate() before the directory is listed. They call
sysfs_create_lazy_priv_bin_file() for the file, or for all the files,
that the object has, and sysfs creates what is missing. It does so with
the credentials of the kernel: with SELinux the label of a new node can
depend on the task that creates it, and it must not depend on who looks
first. A file that is created after its directory was given a label of
its own gets its label from that, like any new kernfs_node.

The owner reports with sysfs_update_priv_bin_file() that a file was
added, removed or changed. sysfs drops the failed lookups of the name,
and replaces the file if it had been created.

sysfs holds one mutex around the callbacks and the report. The owner
changes its data first and reports afterwards, so a file that was
created from the old data is always removed by the report, and the
owner needs no lock of its own in the callbacks. sysfs_remove_dir()
clears kobj->sd before it waits for the callbacks, which
sysfs_create_lazy_priv_bin_file() copes with.

A lookup that fails for lack of memory returns -ENOMEM and leaves no
negative dentry.

Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 fs/sysfs/dir.c        |   3 ++
 fs/sysfs/file.c       | 111 ++++++++++++++++++++++++++++++++++++++++++
 fs/sysfs/mount.c      |   3 +-
 fs/sysfs/sysfs.h      |   2 +
 include/linux/sysfs.h |  36 ++++++++++++++
 5 files changed, 154 insertions(+), 1 deletion(-)

diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
index ffdcd4153..f8a5e0eee 100644
--- a/fs/sysfs/dir.c
+++ b/fs/sysfs/dir.c
@@ -65,6 +65,9 @@ int sysfs_create_dir_ns(struct kobject *kobj, const struct ns_common *ns)
 	}
 
 	kobj->sd = kn;
+	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
+	    kobj->ktype->priv_bin_ops->lookup)
+		kernfs_enable_lazy_dir(kn);
 	return 0;
 }
 
diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 6cc50b039..634893489 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -9,6 +9,7 @@
  * Please see Documentation/filesystems/sysfs.rst for more information.
  */
 
+#include <linux/cred.h>
 #include <linux/module.h>
 #include <linux/kobject.h>
 #include <linux/slab.h>
@@ -727,6 +728,116 @@ int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
 	return ret;
 }
 
+/* serializes the creation of lazy files with sysfs_update_priv_bin_file() */
+static DEFINE_MUTEX(sysfs_lazy_mutex);
+
+/**
+ * sysfs_create_lazy_priv_bin_file - create a lazy file of an object
+ * @kobj: object
+ * @name: name of the file
+ * @mode: mode of the file, of which only the read bits are used
+ * @size: size of the file, 0 if it is not known; reads are not bounded then
+ * @priv: what &sysfs_priv_bin_ops.read gets to identify the file
+ *
+ * Only for &sysfs_priv_bin_ops.lookup and &sysfs_priv_bin_ops.populate. The
+ * file is created, unless @kobj has something called @name already.
+ *
+ * Return: 0 if @kobj has something called @name now, a negative error code
+ * otherwise, -ENOENT if @kobj is being removed from sysfs.
+ */
+int sysfs_create_lazy_priv_bin_file(struct kobject *kobj, const char *name,
+				    umode_t mode, size_t size, void *priv)
+{
+	static struct lock_class_key key;
+	struct kernfs_node *parent, *kn;
+	kuid_t uid;
+	kgid_t gid;
+
+	lockdep_assert_held(&sysfs_lazy_mutex);
+
+	/*
+	 * sysfs_remove_dir() clears this before it removes the directory,
+	 * which waits for our caller. So the directory itself stays.
+	 */
+	parent = READ_ONCE(kobj->sd);
+	if (!parent)
+		return -ENOENT;
+
+	/* &sysfs_priv_bin_ops.populate describes the files that exist, too */
+	kn = kernfs_find_and_get(parent, name);
+	if (kn) {
+		kernfs_put(kn);
+		return 0;
+	}
+
+	kobject_get_ownership(kobj, &uid, &gid);
+	/* what is created must not depend on who looks first */
+	scoped_with_kernel_creds()
+		kn = __kernfs_create_file(parent, name, mode & 0444, uid, gid,
+					  size, &sysfs_priv_bin_kfops_ro, priv,
+					  NULL, &key);
+	/* something else of that name was created meanwhile */
+	if (kn == ERR_PTR(-EEXIST))
+		return 0;
+	return PTR_ERR_OR_ZERO(kn);
+}
+
+/**
+ * sysfs_update_priv_bin_file - update a lazy file of an object
+ * @kobj: object
+ * @name: name of the file
+ *
+ * To be called after a lazy file has been added to @kobj, removed from it, or
+ * is to be created with other arguments. A file that was not created yet is
+ * left to the next lookup. A file that exists is removed, and created again
+ * from what &sysfs_priv_bin_ops.lookup describes now. The caller must make
+ * sure that @kobj is not removed from sysfs at the same time.
+ */
+void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name)
+{
+	struct kernfs_node *kn;
+
+	mutex_lock(&sysfs_lazy_mutex);
+	kn = kernfs_find_and_get(kobj->sd, name);
+	if (kn) {
+		if (sysfs_is_priv_bin_file(kn)) {
+			kernfs_remove(kn);
+			/* if this fails, the next lookup creates the file */
+			kobj->ktype->priv_bin_ops->lookup(kobj, name);
+		}
+		kernfs_put(kn);
+	}
+	kernfs_invalidate_lazy_dir(kobj->sd);
+	mutex_unlock(&sysfs_lazy_mutex);
+}
+
+static int sysfs_lazy_lookup(struct kernfs_node *parent, const char *name)
+{
+	struct kobject *kobj = parent->priv;
+	int ret;
+
+	mutex_lock(&sysfs_lazy_mutex);
+	ret = kobj->ktype->priv_bin_ops->lookup(kobj, name);
+	mutex_unlock(&sysfs_lazy_mutex);
+	return ret;
+}
+
+static int sysfs_lazy_populate(struct kernfs_node *parent)
+{
+	struct kobject *kobj = parent->priv;
+	int ret;
+
+	mutex_lock(&sysfs_lazy_mutex);
+	ret = kobj->ktype->priv_bin_ops->populate(kobj);
+	mutex_unlock(&sysfs_lazy_mutex);
+	return ret;
+}
+
+struct kernfs_syscall_ops sysfs_syscall_ops = {
+	.lazy_lookup	= sysfs_lazy_lookup,
+	.lazy_populate	= sysfs_lazy_populate,
+};
+
 static int internal_change_owner(struct kernfs_node *kn, kuid_t kuid,
 				 kgid_t kgid)
 {
diff --git a/fs/sysfs/mount.c b/fs/sysfs/mount.c
index 88c10823f..588a3df64 100644
--- a/fs/sysfs/mount.c
+++ b/fs/sysfs/mount.c
@@ -86,7 +86,8 @@ int __init sysfs_init(void)
 {
 	int err;
 
-	sysfs_root = kernfs_create_root(NULL, KERNFS_ROOT_EXTRA_OPEN_PERM_CHECK,
+	sysfs_root = kernfs_create_root(&sysfs_syscall_ops,
+					KERNFS_ROOT_EXTRA_OPEN_PERM_CHECK,
 					NULL);
 	if (IS_ERR(sysfs_root))
 		return PTR_ERR(sysfs_root);
diff --git a/fs/sysfs/sysfs.h b/fs/sysfs/sysfs.h
index f4583dcaf..80d33265b 100644
--- a/fs/sysfs/sysfs.h
+++ b/fs/sysfs/sysfs.h
@@ -27,6 +27,8 @@ void sysfs_warn_dup(struct kernfs_node *parent, const char *name);
 /*
  * file.c
  */
+extern struct kernfs_syscall_ops sysfs_syscall_ops;
+
 int sysfs_add_file_mode_ns(struct kernfs_node *parent,
 		const struct attribute *attr, umode_t amode, kuid_t uid,
 		kgid_t gid, const struct ns_common *ns);
diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
index b18918cda..b7a495a85 100644
--- a/include/linux/sysfs.h
+++ b/include/linux/sysfs.h
@@ -355,10 +355,30 @@ struct bin_attribute {
  * for objects with so many files that an attribute for each of them is a
  * burden. All such files of an object are served by its
  * &kobj_type.priv_bin_ops.
+ *
+ * With @lookup, the object also has lazy files: private binary files that are
+ * created only once they are used. They take no memory until then, and stay
+ * from then on.
+ *
+ * @lookup: optional; @name is looked up in the directory of the object and is
+ *	    not there: call sysfs_create_lazy_priv_bin_file() if it is a lazy
+ *	    file
+ * @populate: needed with @lookup; the directory of the object is about to be
+ *	      listed: call sysfs_create_lazy_priv_bin_file() for all the lazy
+ *	      files
+ *
+ * Both return 0, or the error of sysfs_create_lazy_priv_bin_file(), which
+ * fails the lookup or the listing.
+ *
+ * @lookup and @populate are called with a mutex of sysfs held, which
+ * sysfs_update_priv_bin_file() takes as well. So a file that they describe
+ * is created before a later change of it is processed.
  */
 struct sysfs_priv_bin_ops {
 	ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
 			loff_t off, size_t count);
+	int (*lookup)(struct kobject *kobj, const char *name);
+	int (*populate)(struct kobject *kobj);
 };
 
 /* macros to create static binary attributes easier */
@@ -459,6 +479,9 @@ int __must_check sysfs_create_priv_bin_file(struct kobject *kobj,
 					    size_t size, void *priv);
 int sysfs_remove_priv_bin_file(struct kobject *kobj, const char *name,
 			       const void *priv);
+int sysfs_create_lazy_priv_bin_file(struct kobject *kobj, const char *name,
+				    umode_t mode, size_t size, void *priv);
+void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name);
 
 int __must_check sysfs_create_link(struct kobject *kobj, struct kobject *target,
 				   const char *name);
@@ -639,6 +662,19 @@ static inline int sysfs_remove_priv_bin_file(struct kobject *kobj,
 	return 0;
 }
 
+static inline int sysfs_create_lazy_priv_bin_file(struct kobject *kobj,
+						  const char *name,
+						  umode_t mode, size_t size,
+						  void *priv)
+{
+	return 0;
+}
+
+static inline void sysfs_update_priv_bin_file(struct kobject *kobj,
+					      const char *name)
+{
+}
+
 static inline int sysfs_create_link(struct kobject *kobj,
 				    struct kobject *target, const char *name)
 {
-- 
2.47.3

