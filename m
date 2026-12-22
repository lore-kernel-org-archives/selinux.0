Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969711;
	b=e4vtLR9817gdrS4+jKwH1qZh7a/EnCbWKfiXN8Grvs/tpEcsGEbTftaB8fjldB4GpSVa
	 qtfih47LZlzXh9KfMlHkHfuOPNLkW0XzDk+cz1hJyUyYK6+CuWQLFkbHZZbCXAshMIBIb
	 ksN5TRVybqsTdQy7Nzhq5qxCkV6Ve8RH8Qsf1UrtQLtvruNQHzWrrQlLgqy8OT4LVd0HZ
	 vGmLOslY8jI/IIhRqR+omcIi2ugZ+WpkvkoTcItgyH/J6wbWLUyO83WC625GJQM+mRhPm
	 yUX0dHUrPtjVcf+i4B9VmLxfijD6ggau6xdyNUDqUlKUOq03nUbk5bd9tocxrjC7wKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
	b=lAJro4xjRaL7szRDfdH1WZa5/AMhMFJT+w7al/MmLfatXtUE2oaeA83+4xRHYJBEHKyx
	 m0bYx4sRYAfYTcUCsq9toLSEcSsyPT2EGYX+BR4rjaRIZVXlgOOrONSjcTrd+R6WKkbJr
	 wu56Z0kT0ECw4c0QhrRWq4oxBQkvSEh9IMH1RFLUrmNK5E31aqguBQmSCU+OQAoRQhKQv
	 hCdOPSdAZty0cV4Fr1sYopb8bgsTr/3tZhRieX3dHnIUzK3LIp1zOWY5h6JtfuxumQJvs
	 ucht96ErQzoiECPpCJx8BKK/9Nbdn6q1gg9y927gU2iq/oT/g8op8bdNW1Vb5GrRbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F5A606A33A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F5A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so893540c88.1
        for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 12:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969710; x=1798574510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=qtQYGHerZ5Ei065p7j1dG9YNEn8L8a6GM7MCZYBqsojdacQ4Dmpnn0rFjjA81I9bm8
         /9j8W7Qb41yNUB7df9MATAR/2EGSxs0VWEvc7e2oK1F9fhhF/t6mYNwt8r9SYxWVtRmS
         12TKgvXnAqD+YtcvH9FlWNP/l31ZmtzHRkMO20kCcSjE4DJ5eRPAyuwbxml273O4gIHZ
         F9nEUsFoFfIv7+ihq+ssfGE7EDCHlwYQgYgkBQ9uurMkkM8xrA+H9vk+3v4vc6+0/lad
         1vT1w3/I681JNlF32+NIoXVBxkbQdEdBOhnOlxpMpXSbOLbSQvkkwN3pFTDMvb313lgR
         mSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969710; x=1798574510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=u0xcCwXnIKFYDrDlvcmCvSGyq8GWFWpy9jB1dHTQI0E4iL2/6mLCFwx5kcbmJ8Ef1p
         j35dUWwOJsblOUdxvOaTjzAXrZmSmnLN1BeAmzStE7T0vByG0SF3wxQqAA/mW20M8/SI
         7B7P687lvftlvQIrQzFkXLUKzH/LAvGC4LAZF6m0U1OkzGdlDe2skBpXjOTHjsPCvFim
         CI0D/jM+7aChqiVVXjJGFVCQ7TgGGkQFfqwtRztRaTc7xtZqzTW/w21qenIjMxWo5fRn
         BZeICrXOdqaDw24FPHXYgibkDL4/5vftqyawH4fwsRLXF8DJmgmcDZWPHco70pfksxgD
         FPDA==
X-Forwarded-Encrypted: i=1; AL+hErH2+D8GzddFHZCFZPeLAcTbv4OOVWclf4oShVs0j7cQleio3ci63ImRBn820ZyEfxWq5o38ET0y@vger.kernel.org
X-Gm-Message-State: AB4q+uGcO0btQV++8k88Sf/Hggur3PXHsP6WFyAX2LozteoSecGdpxA9
	6zs254s5edk2XScvM7ryHuElMfYtirOTFBbW4MYSWGyDj0x6PYQayebl
X-Gm-Gg: AZFdTZc3huReZViRL5blUrJfPO7+PT922kMi6n3d48Te4mAt9DuObhAd7a6A4GrCiPP
	nClbttmrLZp4EXw7iI7C3E3Ht8v/Qkf1frxtXWX8/Ut8mHYTPB11wtyTpvmR9ZoEVl0rJV6g8aw
	YCJpJl6SNzxIl21iNN800Njw+6UHcjb9jELX7UitxVvSVmycBnUUJAGMN/ArsbCoYAJCn51e+mi
	0FqOnU4TD5zYDfKk0jOm7nwI359Ar/JfAOytP4EuUlmadtTukDJIvYmWcCGPmHYO5tblML9yAf7
	grhicHs/BgE+cddGGuNUBJVxRJ4daEAeQWryWlfT1QPPKuUoN5WIDdWLLGASzrRGVLP3Jr8BBCB
	EQNOJj2DLqtyd+naLLnyTqyixPz3S/S8WoCoeDLJUy2af3xa9gB2ZVQjqG36zjfsq7CGnfSF6BB
	Ktr6CQ1HhjYFeuWGkAF7MIkrQ+Ll0vd7s6SYXLmAOTQgkHdUBK0zQoE5C9c9tSZAYLIwskUiIfR
	gz4uKYxchJCWTlJLs8gEUCb2xA9i7gVMXVvG0h/8/pjOIQA5C6XgI1j14Ondoik0eG3EsfOxtjF
	aEcH16LISNQB3kspFOsRlBwUg65krENl2yknpumiVcaiXODT8xVYhpgkiy0XzN9Qi3VXTWgfQy8
	bEAE48CHzDqgNiH9D+lZZqFYQ6Pin76IjU7uqvfkGKm1j6ventcaCc19q6cWOJvDYqWRIRmEiWh
	ysLG3Y+kKkWTAZ
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2724495c88.6.1797969710131;
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:49 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 1/6] net: add get_net_ns_after() to walk namespaces in cookie order
Date: Tue, 22 Dec 2026 12:01:42 -0800
Message-ID: <20261222200147.131735-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

A multipart dump can release its namespace reference before waiting for
userspace and use the namespace ID to resume. Expose the existing nstree
successor lookup and add a helper to read the last published ID. Bound
the successor search by this ID and skip namespaces at refcount zero.

The bound limits forward progress to a finite range of IDs. Allocation
precedes publication, so a lower ID may still become visible during
the walk. Without CONFIG_NET_NS the type-specific tree is empty.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/nstree.h      |  2 ++
 include/net/net_namespace.h |  1 +
 kernel/nstree.c             | 25 +++++++++++++++++--------
 net/core/net_namespace.c    | 29 +++++++++++++++++++++++++++++
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/include/linux/nstree.h b/include/linux/nstree.h
index eeed713804be..ef380970adbc 100644
--- a/include/linux/nstree.h
+++ b/include/linux/nstree.h
@@ -45,6 +45,8 @@ u64 __ns_tree_gen_id(struct ns_common *ns, u64 id);
 void __ns_tree_add(struct ns_common *ns, struct ns_tree_root *ns_tree);
 void __ns_tree_remove(struct ns_common *ns, struct ns_tree_root *ns_tree);
 struct ns_common *ns_tree_lookup_rcu(u64 ns_id, int ns_type);
+u64 ns_tree_last_id(struct ns_tree_root *root);
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type);
 struct ns_common *__ns_tree_adjoined_rcu(struct ns_common *ns,
 					 struct ns_tree_root *ns_tree,
 					 bool previous);
diff --git a/include/net/net_namespace.h b/include/net/net_namespace.h
index 4a4d72080acd..1b0466672537 100644
--- a/include/net/net_namespace.h
+++ b/include/net/net_namespace.h
@@ -464,6 +464,7 @@ int peernet2id_alloc(struct net *net, struct net *peer, gfp_t gfp);
 int peernet2id(const struct net *net, struct net *peer);
 bool peernet_has_id(const struct net *net, struct net *peer);
 struct net *get_net_ns_by_id(const struct net *net, int id);
+struct net *get_net_ns_after(u64 cookie, u64 limit);
 
 struct pernet_operations {
 	struct list_head list;
diff --git a/kernel/nstree.c b/kernel/nstree.c
index 44e07d0fa8e5..1935ddec3011 100644
--- a/kernel/nstree.c
+++ b/kernel/nstree.c
@@ -610,14 +610,23 @@ static ssize_t do_listns_userns(struct klistns *kls)
 	return ret;
 }
 
-/*
- * Lookup a namespace with id > ns_id in either the unified tree or a type-specific tree.
- * Returns the namespace with the smallest id that is > ns_id.
- *
- * No reference is taken. The caller must hold rcu_read_lock() and may only
- * use the result as the starting point of an RCU list walk.
+/* Last currently published ID in this type-specific tree. */
+u64 ns_tree_last_id(struct ns_tree_root *root)
+{
+	struct list_head *head = &root->ns_list_head;
+
+	guard(ns_tree_locked_reader)();
+	if (list_empty(head))
+		return 0;
+	return list_last_entry(head, struct ns_common,
+			       ns_tree_node.ns_list_entry)->ns_id;
+}
+EXPORT_SYMBOL_GPL(ns_tree_last_id);
+
+/* Return the first namespace after ns_id. The caller holds rcu_read_lock()
+ * and must acquire a reference before using the result outside RCU.
  */
-static struct ns_common *lookup_ns_id_after(u64 ns_id, int ns_type)
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type)
 {
 	struct ns_common *ret = NULL;
 	struct ns_tree_root *ns_tree = NULL;
@@ -710,7 +719,7 @@ static ssize_t do_listns(struct klistns *kls)
 	rcu_read_lock();
 
 	if (kls->last_ns_id) {
-		first_ns = lookup_ns_id_after(kls->last_ns_id, ns_type);
+		first_ns = ns_tree_lookup_after_rcu(kls->last_ns_id, ns_type);
 		if (!first_ns) {
 			rcu_read_unlock();
 			return -ENOENT;
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..e4439c9dca26 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -392,6 +392,35 @@ struct net *get_net_ns_by_id(const struct net *net, int id)
 }
 EXPORT_SYMBOL_GPL(get_net_ns_by_id);
 
+/**
+ * get_net_ns_after - get the next live netns in cookie order
+ * @cookie: return the netns with the smallest cookie greater than this
+ * @limit: highest cookie eligible for this walk
+ *
+ * Namespaces whose refcount already dropped to zero are skipped. The caller
+ * must put_net() the result. Returns NULL when there is none, which is always
+ * the case without CONFIG_NET_NS.
+ */
+struct net *get_net_ns_after(u64 cookie, u64 limit)
+{
+	struct ns_common *ns;
+	struct net *net = NULL;
+
+	rcu_read_lock();
+	while ((ns = ns_tree_lookup_after_rcu(cookie, CLONE_NEWNET))) {
+		if (ns->ns_id > limit)
+			break;
+		net = maybe_get_net(to_net_ns(ns));
+		if (net)
+			break;
+		cookie = ns->ns_id;
+	}
+	rcu_read_unlock();
+
+	return net;
+}
+EXPORT_SYMBOL_GPL(get_net_ns_after);
+
 static __net_init void preinit_net_sysctl(struct net *net)
 {
 	net->core.sysctl_somaxconn = SOMAXCONN;
