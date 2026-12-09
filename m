Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828039;
	b=aQjKStncL8E6120dEAJVq11vXVQDLQ7FFn6LsYCRxo08JaUf+0aFYuYqCaX1yxv1Eus7
	 LPiQbmGLm4TGYLBn3wx0W8CXsVIqzYC6495Vvgl95FyaNwGkl4aHY7G2et/Hb75Xw24zg
	 3WACkbN0GQ31dJSVMQNJisroLJHto/TqOKliHAlhCnTdd2fMQQNtBuJ4JF1u8uQrSdwqN
	 TWpZeUYRgmcF8RE6FdWX5c+6s17sev1Su1ffddrAP/GReTWt8ouVGAZJuPNH+YMk+hrfJ
	 /holt2qeXlFDmy7AnzW0VQZGzIDq8QQmuxcJwD3uvH9uPOM2u2XzBTd042OQCMC4Y6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828039;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LiEuh5HMI2UB3v6CorK0Ur193poIfgyxmhak/Aw4FC0=;
	b=wILXyP+pPFud3mn2+ICx6ujG1ywC/C3SHtzAsuTw6SUmc+70LPEo721RCQGlqYoyJ9zD
	 ZQhX9tNZcWMpuiXQY91dqhWJ472n13pnHc2GJFIXRlwwUAM/dRoDkRwNElibsU9dngU5b
	 i926V284t9ZfEmBaTgPJXTTUWrwVrpmQMDKuo/HocN5Xvqogy6MWrmHrYn9oTUlaxP1zk
	 71T3U8gUAkTEoL145Lt7MKfhWZnylOAHgJ1Ni8a6nJBfAAwOyx/4O+Llqfzn9nW9jSJMO
	 BwTUoUMA9EVx/A5whv6uMAaUQrjEs4w/1csWWCaIXo7IdJgBenAlfY0QCLRs0NQYxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4BK896o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B310606A6AC;
	Wed,  9 Dec 2026 14:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4BK896o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA95E1F00A11;
	Wed,  9 Dec 2026 14:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828038;
	bh=LiEuh5HMI2UB3v6CorK0Ur193poIfgyxmhak/Aw4FC0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=h4BK896o0tYt8ChN7KZOSk4/wvx0jjUdXWI2vA4qz1B/0gKl9MnN0e1RAnH/kVLKE
	 tm8+GPWaxvaa9yg0hDXrCT3fJYzk4CSVwhtobE+1KXXraTMEmHrNomLOJaUu6147Ix
	 gItx7V6D8oCLqP/dXHKsHPTSJGOBqxFQpVYe0lbS71yDPiyr3loAzDoXXInWkDM1bv
	 BjG5B6bzu7TZj9MOnPCmIssYErWD5y0EIeJY8qheWY1vqjayv4OlsZoNS0NzGse0jt
	 hWX3dOLNJs+Pqz8RdarwJ+MYZPoA7/vXFx4W09NuXXKmodPGTw04ROq/u76ppJXa5l
	 QeqiJ3hxvdG7w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:02 +0100
Subject: [PATCH RFC v3 19/26] time/namespace: add timens_on_exec()
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-exec-update_lock-v3-19-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5347; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SgLe2pxYaZweozNBGdjI77gex57aWzBdadJebVqOQe8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsxzCaQ7O0fxfc/iXFZ14Z6fJOz8RlvqsS1N
 2KpLmq/tReJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrMQAKCRCOsFbVPuyx
 LSpfD/9jS0c75ZENYCZHZtbg7hEwdwrfYT05WXsIW90s6v+EcKQNlISXCpWpFjtWu5483bwBGAd
 r/N0ZSjy2SnEduwWQbkEuIGaTOKj5XX/+XbWwoL65JHeUTmlQyLe1eF597cwmLRX4cGfeqkak6+
 KmGzSTip+5vsZVVFGGraDHXysSG4QzdMLg2MHmYssPfsEHOBEeMOQrhmuEQ+RBSx0RKr7vhK/Ft
 roS9oqKpeO/wp9xDo14y5ef0CIb/OJkg7sS9YYJ8msb1rRtTSXUkXnc2MTNiltv2is2xH4MqDCV
 o+46RGUmy/U9YARBVbCdUSNUqm80ZkvKLcsh0/SAQHxe9irxq9o3g3hclSz00B60LI2Gnr/vfmj
 zLyH7vnMVg2M1wNSgDYO7COoYMQnXD+lUADbKPEncmgajuYaEEQ31YAzE+SEIrhzurUvddNTqxh
 ERhzYXJ7VmcZX9hnp1b19B017+d3ReEFzfUfhgHS3R5Q3Z0PO0bYuFAJ9ZaDVa2KYcZ/3/+grFU
 n5+DtKL1QgS2E+AeHV3nPMJ2wvC6BG+IPkzhbOoSNqJadw0IoFM+2gpFQs93FK7iiVV7Ik/UNk0
 9T8Wku9cgT8SJQWtRFidLFKpQ3NaUQCyZp1qc1fHyI+D4qM4h6s/oWEcdQ68B6AtFFZYl4/Haxt
 rg1G+ugVX/w+gjQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A task that has unshared its time namespace is moved into the new time
namespace when it execs. exec uses timens_on_fork() for that. It moves
the nsproxy into the time namespace of its children, freezes the offsets
of that time namespace and unmaps the vdso data of the mm the task is on
so that it's faulted in again for the new time namespace.

But exec doesn't need the vdso data to be unmapped. The task is on its
new mm when it switches and that mm doesn't have the vdso mapped yet.
The binfmt maps it later and vvar_fault() picks the page for the time
namespace the task is in then.

Add timens_on_exec() which does the same as timens_on_fork() but leaves
the vdso alone. It doesn't look at the task or its mm so it can be
called before the mm is switched and it doesn't take the mmap lock.

exec will use it in the next patch. No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/time_namespace.h   |  5 +++++
 kernel/time/namespace.c          | 28 +++++++++++++++++++++++++---
 kernel/time/namespace_internal.h |  4 ++++
 kernel/time/namespace_vdso.c     |  5 ++---
 4 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/include/linux/time_namespace.h b/include/linux/time_namespace.h
index 58bd9728df58..e382d177d5bf 100644
--- a/include/linux/time_namespace.h
+++ b/include/linux/time_namespace.h
@@ -53,6 +53,7 @@ struct time_namespace *copy_time_ns(u64 flags,
 				    struct time_namespace *old_ns);
 void free_time_ns(struct time_namespace *ns);
 void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk);
+void timens_on_exec(struct nsproxy *nsproxy);
 
 static inline void put_time_ns(struct time_namespace *ns)
 {
@@ -142,6 +143,10 @@ static inline void timens_on_fork(struct nsproxy *nsproxy,
 	return;
 }
 
+static inline void timens_on_exec(struct nsproxy *nsproxy)
+{
+}
+
 static inline void timens_add_monotonic(struct timespec64 *ts) { }
 static inline void timens_add_boottime(struct timespec64 *ts) { }
 
diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
index 635f7e544bcc..3229d03b20b2 100644
--- a/kernel/time/namespace.c
+++ b/kernel/time/namespace.c
@@ -210,20 +210,42 @@ static int timens_install(struct nsset *nsset, struct ns_common *new)
 	return 0;
 }
 
-void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk)
+/* Move @nsproxy into the time namespace of its children. */
+static struct time_namespace *timens_switch(struct nsproxy *nsproxy)
 {
 	struct ns_common *nsc = &nsproxy->time_ns_for_children->ns;
 	struct time_namespace *ns = to_time_ns(nsc);
 
 	/* create_new_namespaces() already incremented the ref counter */
 	if (nsproxy->time_ns == nsproxy->time_ns_for_children)
-		return;
+		return NULL;
 
 	get_time_ns(ns);
 	put_time_ns(nsproxy->time_ns);
 	nsproxy->time_ns = ns;
+	return ns;
+}
+
+void timens_on_fork(struct nsproxy *nsproxy, struct task_struct *tsk)
+{
+	struct time_namespace *ns = timens_switch(nsproxy);
+
+	if (ns)
+		timens_commit(tsk, ns);
+}
+
+/*
+ * An exec moves the task into the time namespace of its children. @nsproxy
+ * is the nsproxy the task switches to once it has its new mm. That mm has
+ * no vdso data mapped yet so there's nothing to unmap and this can be
+ * called before the mm is switched.
+ */
+void timens_on_exec(struct nsproxy *nsproxy)
+{
+	struct time_namespace *ns = timens_switch(nsproxy);
 
-	timens_commit(tsk, ns);
+	if (ns)
+		timens_set_vvar_page(ns);
 }
 
 static struct user_namespace *timens_owner(struct ns_common *ns)
diff --git a/kernel/time/namespace_internal.h b/kernel/time/namespace_internal.h
index b37ba179f43b..f037439d12cf 100644
--- a/kernel/time/namespace_internal.h
+++ b/kernel/time/namespace_internal.h
@@ -15,6 +15,7 @@ extern struct mutex timens_offset_lock;
 #ifdef CONFIG_TIME_NS_VDSO
 int timens_vdso_alloc_vvar_page(struct time_namespace *ns);
 void timens_vdso_free_vvar_page(struct time_namespace *ns);
+void timens_set_vvar_page(struct time_namespace *ns);
 #else /* !CONFIG_TIME_NS_VDSO */
 static inline int timens_vdso_alloc_vvar_page(struct time_namespace *ns)
 {
@@ -23,6 +24,9 @@ static inline int timens_vdso_alloc_vvar_page(struct time_namespace *ns)
 static inline void timens_vdso_free_vvar_page(struct time_namespace *ns)
 {
 }
+static inline void timens_set_vvar_page(struct time_namespace *ns)
+{
+}
 #endif /* CONFIG_TIME_NS_VDSO */
 
 #endif /* _TIME_NAMESPACE_INTERNAL_H */
diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..59777131981c 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -83,8 +83,7 @@ struct page *find_timens_vvar_page(struct vm_area_struct *vma)
 	return NULL;
 }
 
-static void timens_set_vvar_page(struct task_struct *task,
-				struct time_namespace *ns)
+void timens_set_vvar_page(struct time_namespace *ns)
 {
 	struct vdso_time_data *vdata;
 	struct vdso_clock *vc;
@@ -138,7 +137,7 @@ static int vdso_join_timens(struct task_struct *task, struct time_namespace *ns)
 
 void timens_commit(struct task_struct *tsk, struct time_namespace *ns)
 {
-	timens_set_vvar_page(tsk, ns);
+	timens_set_vvar_page(ns);
 	vdso_join_timens(tsk, ns);
 }
 

-- 
2.53.0

