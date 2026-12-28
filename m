Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492152;
	b=ZSGIf4NBPUtl6c+U1/V2n1lgGfABhmzOqSlIUeW0Z1jK+15cnWQbosDq1CPD39/vm9rd
	 CFliF7rYMdOABZjA4ET9SVvzJBemMppYYNsKhqU7mpjBe5CANZ0XbFansIZBi6HIr/4Bz
	 FkrAJvio4IxzwBxymFKeh+sNB+RpPPYUjGLFhYPJocJOs/WoSL74qnJ4N8ujXH5DKIvK8
	 cFJCjldoV1we0GdmmQeq1ci6URRZ8stdazvAa+QGrvvvwf23VnaWjBABt5/YENiPOlngk
	 bv/sw86CvoRnPuqWQowiKPRZn7+7vWOpUrkTMV5As5wG3kfqKTSO7hvEpbODLAzzriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mPKroxi+qno/H3qRGmNqZ8nSqgsoDRMsfqyUgpt4+gM=;
	b=fkE70pbsmDagPoWaLeVEhtICGV+1Sm5xY2xIKPs+kzjuvQ2gA4STvrzh64B2lg2tzjTI
	 tXBQ79FrDaN/ANC/Zszp/BKfb6VBMH/TPmZ5xCWut3ObhhWChFgkjiY6726CL8z3dT+2I
	 2keMFxPkRppjlvUrWROqEYeodPpMp4omFOn0zevPKfhP/rYaqkCM/yd+Bws80ImFbz7Eh
	 kUA+7WPn9KHjjaKVOYuygqKpox8a7jWvfbuRBzX4Lq56TQ1bUhn+GGpuPIP0hjMFadsiI
	 Dl1fvdA2AHI8IQQe6xBj9xJgNhg1lcWjmKAm732TjkcTWYXD30AmaRwH0yzNjxprVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMg6FTqB;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC7E606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC7E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMg6FTqB
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-951589aea94so579497185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492150; x=1799096950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPKroxi+qno/H3qRGmNqZ8nSqgsoDRMsfqyUgpt4+gM=;
        b=aMg6FTqBlDnKm9oduGL15sQBKa/4R4YjnH7MBvXXufPJYqi0zq4jj9ExLxQBurZaRK
         AnViyA4QmVXZLNS4hQIykiD3XqLTAJdpvdyhrwzwnsDpvZm0GoNDHT6g4uLgnR0gtGoX
         c35E8S6fPoKgGzMoMZl78d3H3WZV6WKMAeIp722oKlLCsvFc7c+N1Re2vFSTqRYn+60m
         jVjH8Nxd34VXSjj+rFAJlENP4009WcuJ3AfnxpT5L8Gc1/19zJpN0OBIzxNiLX7GrrFW
         PFdNmnAWSXqOAHSQrbdiko6uQpnNNARswqxq4In0UIs2lLVlwijeXnsdzPCs2LhYTdJm
         /ERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492150; x=1799096950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mPKroxi+qno/H3qRGmNqZ8nSqgsoDRMsfqyUgpt4+gM=;
        b=oG+r7nzIfaCgZ0UJ1ppB6l0on2Y3Rx9QnEFX4AkcbsAAB6HARFBlOYxWqcBgviZWPN
         BPeQ1xEkEbvFEgNO7Exj6dDMDA61urb8T+EdFSe85dzzMAhtsPFwJocOw5PEdqjGa6JT
         0oxcH+9GhyjEVuG7Hb/wVWDrzLUxHwtdTeAUQe7UM5TW57vpHuL2RLKUZ9oc2tbQ/wlh
         3BMdd+EULnOTJxSprUYJt8AezE4vRtvhTV6rkfaNJ/7nofkZrOcX2qkm+GGKKpxcJrkh
         dfnvkMPY8rkwkWdKq99wB4GpZqwdU0692CW4+fWR2RTZM7HpZVNUImziRadjFId/9t6Y
         utbA==
X-Gm-Message-State: AB4q+uE/ORiaP9+7YLkh1KVhP3AD7eqoLcsP3Es4z0GOYHuSvA2WXI6G
	7e0C5FWW2w5zs6sDU5LfYCqtRgcSI3dD9eIZ2POSZObxvsgSBjDb8bubSSthe0lb
X-Gm-Gg: AZFdTZeiQ0MCkw2pfJZiHnhKwYH2EnqIeUtIE94rq0Z2AOdWYMUTaZdtojGaxqqHs+4
	i390jBgKifa5Te6IDGbsICQAJlmFSzdXgQLF9wEYPIwcJ/Ni+IXrojkgpHKp+yp5IZVXcylJDFO
	IBr3JLyD8XNfqwEXIZ0+cW1IzKfV0StO1m1bhl3nTPUYH3+fOTjNUFlKI/cGwegHA+oA/mdxDOI
	AItQl221zrLllHwmf4EOM/jTYu1Hhkye2MayHvPdkt4rM9JiS72ele99issXbFMDHNyGheuuL31
	ggkp6iMAXQcX3wetXs54VnB1FGLG21NiaVB16OqPNvYQVfa6NBFAgyonkraOdi5ORZqbwAd7Lqu
	Gt+7ol8qwfCt28G5L58DNUjD6vX8VvYih3Km1Kp5nFJ/5S13PJbImCjzZUAQ7PA0652d/gIHGVj
	gdqL9xpqcdGdqQ4l71as0hEFNLcXj3wfZxNUMjCZn2bPzl/MoYIyIrNDi/KCxAeKhKLLI5AtfWN
	2cJnTiBKgsDLub0noy2HsuyE2QE7t03VlLdTCgpgKQwZzzJRSMlzG1K3ZQqPUHOQXq9uiMJEiMn
	5kN/faAKGf6BbOr3hbw8xgXtfUKB2a5fpXMcoFo0j/q1c1KjFCz5a9+Z1c7T4ETx+s9UdllDKMk
	FYgOA9TMwjJXio28xCEKIpYTXMXoZsQ4lLA6x0VIAZ+CpuJrpr9/8ZqSPKpqX3t1zk6kjeNqy+1
	o89gT7yzXyBz5Hw+Q1+YDBFMCEmLOkfu5c1uS2WJqvtENQN8yVzE3GH0slh7pRSIoOI9FR
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3129565785a.36.1798492150298;
        Mon, 28 Dec 2026 13:09:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 202/423] libsepol: warn of extended permissions above the bounds of a type
Date: Mon, 28 Dec 2026 16:02:33 -0500
Message-ID: <20261228210648.3758819-202-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

The check of the type bounds only compares permissions.  A bounded
type that is allowed an ioctl or nlmsg command that its parent is not
allowed, or all of them where the parent is limited to some, passes it
as long as both have the permission itself:

    typebounds p_t c_t;
    allow p_t data_t : file ioctl;
    allow c_t data_t : file ioctl;
    allowxperm p_t data_t : file ioctl 0x5401;
    allowxperm c_t data_t : file ioctl 0x5412;

Compare the extended permissions as well, for the unconditional rules
and for each branch of a conditional, and warn:

    Child type c_t is allowed extended permissions that its parent p_t is not, for:
        c_t data_t : file { ioctl }

This is a warning and the policy is built as before: the kernel does
not hold the extended permissions of a type to its bounds, and with
rules in the branches of more than one conditional the comparison is
on the safe side and may find an excess where there is none.

The warning is logged by libsepol for checkpolicy and for the CIL
compiler alike.

Reference: ANT-2026-Y9EIBKEJ
Fixes: 80bc7ee8faad ("Add support for ioctl command whitelisting")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/hierarchy.c                      | 349 +++++++++++++++-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/policies/test-bounds/policy.conf    | 383 ++++++++++++++++++
 libsepol/tests/test-bounds.c                  | 205 ++++++++++
 libsepol/tests/test-bounds.h                  |  10 +
 5 files changed, 929 insertions(+), 20 deletions(-)
 create mode 100644 libsepol/tests/policies/test-bounds/policy.conf
 create mode 100644 libsepol/tests/test-bounds.c
 create mode 100644 libsepol/tests/test-bounds.h

diff --git a/libsepol/src/hierarchy.c b/libsepol/src/hierarchy.c
index b87471ec80cb..e130ba07196c 100644
--- a/libsepol/src/hierarchy.c
+++ b/libsepol/src/hierarchy.c
@@ -26,6 +26,7 @@
  *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
  */
 
+#include <stdbool.h>
 #include <string.h>
 #include <stdlib.h>
 #include <assert.h>
@@ -38,6 +39,8 @@
 #include "debug.h"
 
 #define BOUNDS_AVTAB_SIZE 1024
+/* EXTENDED_PERMS_LEN words for each of the 256 drivers */
+#define BOUNDS_XPERMS_LEN (256 * EXTENDED_PERMS_LEN)
 
 static int bounds_insert_helper(sepol_handle_t *handle, avtab_t *avtab,
 				avtab_key_t *avtab_key, avtab_datum_t *datum)
@@ -288,11 +291,273 @@ static int bounds_add_bad(sepol_handle_t *handle, uint32_t src, uint32_t tgt,
 	return 0;
 }
 
+/*
+ * The extended permissions of one kind (ioctl or nlmsg) that a set of rules
+ * allows a source type on a target type and class. As in the kernel, the
+ * base permission is limited to them only if there is such a rule at all.
+ */
+struct bounds_xperms {
+	bool found;
+	uint32_t perms[BOUNDS_XPERMS_LEN];
+};
+
+/* The permission of class that the extended permissions of a kind refine. */
+static uint32_t bounds_base_perm(policydb_t *p, uint32_t class, bool nlmsg)
+{
+	class_datum_t *cladatum = p->class_val_to_struct[class - 1];
+	const char *name = nlmsg ? "nlmsg" : "ioctl";
+	perm_datum_t *perm;
+
+	if (!cladatum)
+		return 0;
+
+	perm = hashtab_search(cladatum->permissions.table, name);
+	if (!perm && cladatum->comdatum)
+		perm = hashtab_search(cladatum->comdatum->permissions.table,
+				      name);
+
+	return perm ? UINT32_C(1) << (perm->s.value - 1) : 0;
+}
+
+static void bounds_add_xperms(struct bounds_xperms *x, avtab_ptr_t node,
+			      bool nlmsg)
+{
+	const avtab_extended_perms_t *xperms = node->datum.xperms;
+	uint8_t kind = nlmsg ? AVTAB_XPERMS_NLMSG : AVTAB_XPERMS_IOCTLFUNCTION;
+	uint32_t *perms = &x->perms[xperms->driver * EXTENDED_PERMS_LEN];
+	unsigned int i;
+
+	x->found = true;
+
+	if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+		return;
+
+	if (xperms->specified == kind) {
+		for (i = 0; i < EXTENDED_PERMS_LEN; i++)
+			perms[i] |= xperms->perms[i];
+	} else if (!nlmsg && xperms->specified == AVTAB_XPERMS_IOCTLDRIVER) {
+		for (i = 0; i < BOUNDS_XPERMS_LEN; i++) {
+			if (xperm_test(i / EXTENDED_PERMS_LEN, xperms->perms))
+				x->perms[i] = ~UINT32_C(0);
+		}
+	}
+}
+
+static bool bounds_match_cond_xperms(policydb_t *p, avtab_ptr_t node,
+				     const avtab_key_t *k)
+{
+	return node && (node->key.specified & AVTAB_XPERMS) &&
+	       node->key.target_class == k->target_class &&
+	       ebitmap_get_bit(&p->attr_type_map[node->key.source_type - 1],
+			       k->source_type - 1) &&
+	       ebitmap_get_bit(&p->attr_type_map[node->key.target_type - 1],
+			       k->target_type - 1);
+}
+
+/*
+ * Add the extended permission rules of a conditional branch for the source,
+ * target and class of k to x, if given. Return whether there are any.
+ */
+static bool bounds_cond_xperms(policydb_t *p, cond_av_list_t *cur,
+			       const avtab_key_t *k, bool nlmsg,
+			       struct bounds_xperms *x)
+{
+	bool found = false;
+
+	for (; cur; cur = cur->next) {
+		if (!bounds_match_cond_xperms(p, cur->node, k))
+			continue;
+		found = true;
+		if (x)
+			bounds_add_xperms(x, cur->node, nlmsg);
+	}
+
+	return found;
+}
+
+static bool bounds_cond_has_xperms(policydb_t *p, cond_list_t *cond,
+				   const avtab_key_t *k)
+{
+	return bounds_cond_xperms(p, cond->true_list, k, false, NULL) ||
+	       bounds_cond_xperms(p, cond->false_list, k, false, NULL);
+}
+
+/*
+ * Set x to the extended permission rules for the source, target and class of
+ * k that are enabled whenever cond evaluates to state: the unconditional ones
+ * and those of that branch of cond, if given.
+ */
+static void bounds_known_xperms(policydb_t *p, const avtab_key_t *k,
+				cond_list_t *cond, bool state, bool nlmsg,
+				struct bounds_xperms *x)
+{
+	avtab_key_t key = *k;
+	avtab_ptr_t node;
+	ebitmap_node_t *snode, *tnode;
+	cond_av_list_t *cal;
+	unsigned int i, j;
+
+	memset(x, 0, sizeof(*x));
+
+	key.specified = AVTAB_XPERMS;
+	ebitmap_for_each_positive_bit(&p->type_attr_map[k->source_type - 1],
+				      snode, i) {
+		key.source_type = i + 1;
+		ebitmap_for_each_positive_bit(
+			&p->type_attr_map[k->target_type - 1], tnode, j) {
+			key.target_type = j + 1;
+			for (node = avtab_search_node(&p->te_avtab, &key); node;
+			     node = avtab_search_node_next(node, key.specified))
+				bounds_add_xperms(x, node, nlmsg);
+		}
+	}
+
+	if (cond) {
+		cal = state ? cond->true_list : cond->false_list;
+		bounds_cond_xperms(p, cal, k, nlmsg, x);
+	}
+}
+
+/*
+ * Whether the child may have an extended permission that the parent does not
+ * have while cond evaluates to state or, without cond, at any time.
+ *
+ * A branch of another conditional may or may not be enabled then, but always
+ * for the child and the parent alike. So what it allows the child has to be
+ * allowed to the parent by the same branch or by the rules that are known to
+ * be enabled, and if it limits the parent, the child has to be limited too.
+ */
+static bool bounds_xperms_exceeded(policydb_t *p, const avtab_key_t *ckey,
+				   const avtab_key_t *pkey, cond_list_t *cond,
+				   bool state, bool nlmsg)
+{
+	struct bounds_xperms cx, px, cb, pb;
+	cond_list_t *cl;
+	cond_av_list_t *cal;
+	bool limited, unlimited, cfound, pfound;
+	unsigned int b, i;
+
+	bounds_known_xperms(p, ckey, cond, state, nlmsg, &cx);
+	bounds_known_xperms(p, pkey, cond, state, nlmsg, &px);
+
+	/*
+	 * limited: the parent is limited to its extended permissions in some
+	 * state. unlimited: the child is not limited in such a state.
+	 */
+	limited = px.found;
+	unlimited = px.found && !cx.found;
+
+	for (cl = p->cond_list; cl; cl = cl->next) {
+		if (cl == cond)
+			continue;
+
+		for (b = 0; b < 2; b++) {
+			cal = b ? cl->true_list : cl->false_list;
+			cfound = bounds_cond_xperms(p, cal, ckey, nlmsg, NULL);
+			pfound = bounds_cond_xperms(p, cal, pkey, nlmsg, NULL);
+			if (pfound) {
+				limited = true;
+				if (!cfound && !cx.found)
+					unlimited = true;
+			}
+			if (!cfound)
+				continue;
+
+			memset(&cb, 0, sizeof(cb));
+			memset(&pb, 0, sizeof(pb));
+			bounds_cond_xperms(p, cal, ckey, nlmsg, &cb);
+			bounds_cond_xperms(p, cal, pkey, nlmsg, &pb);
+			for (i = 0; i < BOUNDS_XPERMS_LEN; i++)
+				cx.perms[i] |= cb.perms[i] & ~pb.perms[i];
+		}
+	}
+
+	if (!limited)
+		return false;
+	if (unlimited)
+		return true;
+
+	for (i = 0; i < BOUNDS_XPERMS_LEN; i++) {
+		if (cx.perms[i] & ~px.perms[i])
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * Return the permissions in data (which both the child and the parent are
+ * allowed) whose extended permissions for the child are not a subset of
+ * those for the parent. pkey is the parent's source, target and class.
+ */
+static uint32_t bounds_check_xperms(policydb_t *p, cond_list_t *cond,
+				    bool state, uint32_t child, uint32_t tgt,
+				    const avtab_key_t *pkey, uint32_t data)
+{
+	avtab_key_t ckey = *pkey;
+	cond_list_t *cl;
+	uint32_t perm, bad = 0;
+	int nlmsg;
+
+	ckey.source_type = child;
+	ckey.target_type = tgt;
+
+	for (nlmsg = 0; nlmsg < 2; nlmsg++) {
+		perm = data & bounds_base_perm(p, pkey->target_class, nlmsg);
+		if (!perm)
+			continue;
+		if (!bounds_xperms_exceeded(p, &ckey, pkey, cond, state, nlmsg))
+			continue;
+
+		/*
+		 * An unconditional rule is within bounds as well if it is so
+		 * in both states of one conditional that has extended
+		 * permission rules for the child or the parent.
+		 */
+		for (cl = cond ? NULL : p->cond_list; cl; cl = cl->next) {
+			if (!bounds_cond_has_xperms(p, cl, &ckey) &&
+			    !bounds_cond_has_xperms(p, cl, pkey))
+				continue;
+			if (!bounds_xperms_exceeded(p, &ckey, pkey, cl, true,
+						    nlmsg) &&
+			    !bounds_xperms_exceeded(p, &ckey, pkey, cl, false,
+						    nlmsg))
+				break;
+		}
+		if (!cl)
+			bad |= perm;
+	}
+
+	return bad;
+}
+
+/*
+ * Note the permissions of a class on a target for which the child has
+ * extended permissions that the parent does not have. This is reported as a
+ * warning: the kernel does not hold extended permissions to the bounds.
+ */
+static int bounds_add_xbad(sepol_handle_t *handle, uint32_t src, uint32_t tgt,
+			   uint32_t class, uint32_t data, avtab_ptr_t *xbad)
+{
+	avtab_ptr_t cur;
+
+	for (cur = *xbad; cur; cur = cur->next) {
+		if (cur->key.target_type == tgt &&
+		    cur->key.target_class == class) {
+			cur->datum.data |= data;
+			return 0;
+		}
+	}
+
+	return bounds_add_bad(handle, src, tgt, class, data, xbad);
+}
+
 static int bounds_check_rule(sepol_handle_t *handle, policydb_t *p,
 			     avtab_t *global_avtab, avtab_t *cur_avtab,
-			     uint32_t child, uint32_t parent, uint32_t src,
-			     uint32_t tgt, uint32_t class, uint32_t data,
-			     avtab_ptr_t *bad, int *numbad)
+			     cond_list_t *cond, bool state, uint32_t child,
+			     uint32_t parent, uint32_t src, uint32_t tgt,
+			     uint32_t class, uint32_t data, avtab_ptr_t *bad,
+			     int *numbad, avtab_ptr_t *xbad)
 {
 	int rc = 0;
 	avtab_key_t avtab_key;
@@ -325,6 +590,14 @@ static int bounds_check_rule(sepol_handle_t *handle, policydb_t *p,
 				if (rc)
 					goto exit;
 			}
+			d = bounds_check_xperms(p, cond, state, child, i + 1,
+						&avtab_key, data & ~d);
+			if (d) {
+				rc = bounds_add_xbad(handle, child, i + 1,
+						     class, d, xbad);
+				if (rc)
+					goto exit;
+			}
 		}
 	}
 
@@ -334,23 +607,26 @@ exit:
 
 static int bounds_check_cond_rules(sepol_handle_t *handle, policydb_t *p,
 				   avtab_t *global_avtab, avtab_t *cond_avtab,
-				   cond_av_list_t *rules, uint32_t child,
-				   uint32_t parent, avtab_ptr_t *bad,
-				   int *numbad)
+				   cond_list_t *cond, bool state,
+				   uint32_t child, uint32_t parent,
+				   avtab_ptr_t *bad, int *numbad,
+				   avtab_ptr_t *xbad)
 {
 	int rc = 0;
 	cond_av_list_t *cur;
 
-	for (cur = rules; cur; cur = cur->next) {
+	for (cur = state ? cond->true_list : cond->false_list; cur;
+	     cur = cur->next) {
 		avtab_ptr_t ap = cur->node;
 		avtab_key_t *key = &ap->key;
 		avtab_datum_t *datum = &ap->datum;
 		if (!(key->specified & AVTAB_ALLOWED))
 			continue;
 		rc = bounds_check_rule(handle, p, global_avtab, cond_avtab,
-				       child, parent, key->source_type,
-				       key->target_type, key->target_class,
-				       datum->data, bad, numbad);
+				       cond, state, child, parent,
+				       key->source_type, key->target_type,
+				       key->target_class, datum->data, bad,
+				       numbad, xbad);
 		if (rc)
 			goto exit;
 	}
@@ -367,6 +643,7 @@ struct bounds_check_args {
 	uint32_t parent;
 	avtab_ptr_t bad;
 	int numbad;
+	avtab_ptr_t *xbad;
 };
 
 static int bounds_check_rule_callback(avtab_key_t *k, avtab_datum_t *d,
@@ -377,16 +654,18 @@ static int bounds_check_rule_callback(avtab_key_t *k, avtab_datum_t *d,
 	if (!(k->specified & AVTAB_ALLOWED))
 		return 0;
 
-	return bounds_check_rule(a->handle, a->p, NULL, a->cur_avtab, a->child,
-				 a->parent, k->source_type, k->target_type,
-				 k->target_class, d->data, &a->bad, &a->numbad);
+	return bounds_check_rule(a->handle, a->p, NULL, a->cur_avtab, NULL,
+				 false, a->child, a->parent, k->source_type,
+				 k->target_type, k->target_class, d->data,
+				 &a->bad, &a->numbad, a->xbad);
 }
 
 static int bounds_check_child_rules(sepol_handle_t *handle, policydb_t *p,
 				    avtab_t *global_avtab,
 				    struct bounds_cond_info *cond_info,
 				    uint32_t child, uint32_t parent,
-				    avtab_ptr_t *bad, int *numbad)
+				    avtab_ptr_t *bad, int *numbad,
+				    avtab_ptr_t *xbad)
 {
 	int rc;
 	struct bounds_check_args args;
@@ -399,6 +678,7 @@ static int bounds_check_child_rules(sepol_handle_t *handle, policydb_t *p,
 	args.parent = parent;
 	args.bad = NULL;
 	args.numbad = 0;
+	args.xbad = xbad;
 	rc = avtab_map(&p->te_avtab, bounds_check_rule_callback, &args);
 	if (rc)
 		goto exit;
@@ -406,16 +686,16 @@ static int bounds_check_child_rules(sepol_handle_t *handle, policydb_t *p,
 	for (cur = cond_info; cur; cur = cur->next) {
 		cond_list_t *node = cur->cond_list;
 		rc = bounds_check_cond_rules(handle, p, global_avtab,
-					     &cur->true_avtab, node->true_list,
+					     &cur->true_avtab, node, true,
 					     child, parent, &args.bad,
-					     &args.numbad);
+					     &args.numbad, xbad);
 		if (rc)
 			goto exit;
 
 		rc = bounds_check_cond_rules(handle, p, global_avtab,
-					     &cur->false_avtab,
-					     node->false_list, child, parent,
-					     &args.bad, &args.numbad);
+					     &cur->false_avtab, node, false,
+					     child, parent, &args.bad,
+					     &args.numbad, xbad);
 		if (rc)
 			goto exit;
 	}
@@ -427,12 +707,38 @@ exit:
 	return rc;
 }
 
+static void bounds_warn_xperms(sepol_handle_t *handle, policydb_t *p,
+			       uint32_t child, uint32_t parent, avtab_ptr_t cur)
+{
+	if (!cur)
+		return;
+
+	WARN(handle,
+	     "Child type %s is allowed extended permissions that its parent %s is not, for:",
+	     p->p_type_val_to_name[child - 1],
+	     p->p_type_val_to_name[parent - 1]);
+	for (; cur; cur = cur->next) {
+		char *permstr = sepol_av_to_string(p, cur->key.target_class,
+						   cur->datum.data);
+
+		/* the permissions come with a space before each of them */
+		WARN(handle, "    %s %s : %s {%s }",
+		     p->p_type_val_to_name[cur->key.source_type - 1],
+		     p->p_type_val_to_name[cur->key.target_type - 1],
+		     p->p_class_val_to_name[cur->key.target_class - 1],
+		     permstr ?: " <format-failure>");
+
+		free(permstr);
+	}
+}
+
 int bounds_check_type(sepol_handle_t *handle, policydb_t *p, uint32_t child,
 		      uint32_t parent, avtab_ptr_t *bad, int *numbad)
 {
 	int rc = 0;
 	avtab_t global_avtab;
 	struct bounds_cond_info *cond_info = NULL;
+	avtab_ptr_t xbad = NULL;
 
 	rc = bounds_expand_parent_rules(handle, p, &global_avtab, &cond_info,
 					parent);
@@ -440,7 +746,10 @@ int bounds_check_type(sepol_handle_t *handle, policydb_t *p, uint32_t child,
 		goto exit;
 
 	rc = bounds_check_child_rules(handle, p, &global_avtab, cond_info,
-				      child, parent, bad, numbad);
+				      child, parent, bad, numbad, &xbad);
+	if (!rc)
+		bounds_warn_xperms(handle, p, child, parent, xbad);
+	bounds_destroy_bad(xbad);
 
 	bounds_destroy_cond_info(cond_info);
 	avtab_destroy(&global_avtab);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 35c44982b3aa..29008298cdcf 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -27,6 +27,7 @@
 #include "test-linker-bounds.h"
 #include "test-filename-trans.h"
 #include "test-cil-fsuse.h"
+#include "test-bounds.h"
 #include "test-cil-ibpkeycon.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
@@ -126,6 +127,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_fsuse);
+	DECLARE_SUITE(bounds);
 	DECLARE_SUITE(cil_ibpkeycon);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
diff --git a/libsepol/tests/policies/test-bounds/policy.conf b/libsepol/tests/policies/test-bounds/policy.conf
new file mode 100644
index 000000000000..a1f9974f4c3d
--- /dev/null
+++ b/libsepol/tests/policies/test-bounds/policy.conf
@@ -0,0 +1,383 @@
+class process
+class blk_file
+class chr_file
+class dir
+class fifo_file
+class file
+class lnk_file
+class sock_file
+class netlink_route_socket
+
+sid kernel
+sid security
+sid unlabeled
+sid file
+sid port
+sid netif
+sid netmsg
+sid node
+sid devnull
+
+class process { dyntransition transition }
+class file { getattr ioctl open read write }
+class netlink_route_socket { nlmsg read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0; category c1; category c2; category c3;
+category c4; category c5; category c6; category c7;
+category c8; category c9; category c10; category c11;
+category c12; category c13; category c14; category c15;
+category c16; category c17; category c18; category c19;
+category c20; category c21; category c22; category c23;
+
+level s0:c0.c23;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+bool boolean1 false;
+bool boolean2 true;
+
+
+########################################
+#
+# Test start
+#
+########################################
+
+
+## Test 1 (permission the parent lacks - fail)
+
+type test1_t;
+type test1_p_t;
+type test1_c_t;
+typebounds test1_p_t test1_c_t;
+allow test1_p_t test1_t : file ioctl;
+allow test1_c_t test1_t : file { ioctl read };
+
+
+## Test 2 (xperm the parent lacks - fail)
+
+type test2_t;
+type test2_p_t;
+type test2_c_t;
+typebounds test2_p_t test2_c_t;
+allow test2_p_t test2_t : file ioctl;
+allowxperm test2_p_t test2_t : file ioctl 0x5401;
+allow test2_c_t test2_t : file ioctl;
+allowxperm test2_c_t test2_t : file ioctl 0x5412;
+
+
+## Test 3 (xperms are a subset of the parent's - no failure)
+
+type test3_t;
+type test3_p_t;
+type test3_c_t;
+typebounds test3_p_t test3_c_t;
+allow test3_p_t test3_t : file ioctl;
+allowxperm test3_p_t test3_t : file ioctl { 0x5401 0x5412 };
+allow test3_c_t test3_t : file ioctl;
+allowxperm test3_c_t test3_t : file ioctl 0x5412;
+
+
+## Test 4 (xperms for the parent only - fail)
+
+type test4_t;
+type test4_p_t;
+type test4_c_t;
+typebounds test4_p_t test4_c_t;
+allow test4_p_t test4_t : file ioctl;
+allowxperm test4_p_t test4_t : file ioctl 0x5401;
+allow test4_c_t test4_t : file ioctl;
+
+
+## Test 5 (xperms for the child only - no failure)
+
+type test5_t;
+type test5_p_t;
+type test5_c_t;
+typebounds test5_p_t test5_c_t;
+allow test5_p_t test5_t : file ioctl;
+allow test5_c_t test5_t : file ioctl;
+allowxperm test5_c_t test5_t : file ioctl 0x5401;
+
+
+## Test 6 (xperm within a driver of the parent - no failure)
+
+type test6_t;
+type test6_p_t;
+type test6_c_t;
+typebounds test6_p_t test6_c_t;
+allow test6_p_t test6_t : file ioctl;
+allowxperm test6_p_t test6_t : file ioctl { 0x5400-0x54ff };
+allow test6_c_t test6_t : file ioctl;
+allowxperm test6_c_t test6_t : file ioctl 0x5412;
+
+
+## Test 7 (driver of which the parent has one xperm - fail)
+
+type test7_t;
+type test7_p_t;
+type test7_c_t;
+typebounds test7_p_t test7_c_t;
+allow test7_p_t test7_t : file ioctl;
+allowxperm test7_p_t test7_t : file ioctl 0x5412;
+allow test7_c_t test7_t : file ioctl;
+allowxperm test7_c_t test7_t : file ioctl { 0x5400-0x54ff };
+
+
+## Test 8 (xperm without the permission - no failure)
+
+type test8_t;
+type test8_p_t;
+type test8_c_t;
+typebounds test8_p_t test8_c_t;
+allow test8_p_t test8_t : file { ioctl read };
+allowxperm test8_p_t test8_t : file ioctl 0x5401;
+allow test8_c_t test8_t : file read;
+allowxperm test8_c_t test8_t : file ioctl 0x5412;
+
+
+## Test 9 (nlmsg xperm the parent lacks - fail)
+
+type test9_t;
+type test9_p_t;
+type test9_c_t;
+typebounds test9_p_t test9_c_t;
+allow test9_p_t test9_t : netlink_route_socket nlmsg;
+allowxperm test9_p_t test9_t : netlink_route_socket nlmsg 0x12;
+allow test9_c_t test9_t : netlink_route_socket nlmsg;
+allowxperm test9_c_t test9_t : netlink_route_socket nlmsg 0x10;
+
+
+## Test 10 (nlmsg xperms are a subset of the parent's - no failure)
+
+type test10_t;
+type test10_p_t;
+type test10_c_t;
+typebounds test10_p_t test10_c_t;
+allow test10_p_t test10_t : netlink_route_socket nlmsg;
+allowxperm test10_p_t test10_t : netlink_route_socket nlmsg { 0x10 0x12 };
+allow test10_c_t test10_t : netlink_route_socket nlmsg;
+allowxperm test10_c_t test10_t : netlink_route_socket nlmsg 0x12;
+
+
+## Test 11 (attributes - fail for one of two targets)
+
+attribute test11_src_a;
+attribute test11_tgt_a;
+type test11_1_t, test11_tgt_a;
+type test11_2_t, test11_tgt_a;
+type test11_p_t;
+type test11_c_t, test11_src_a;
+typebounds test11_p_t test11_c_t;
+allow test11_p_t test11_tgt_a : file ioctl;
+allowxperm test11_p_t test11_1_t : file ioctl 0x5401;
+allow test11_src_a test11_tgt_a : file ioctl;
+allowxperm test11_src_a test11_tgt_a : file ioctl 0x5412;
+
+
+## Test 12 (bounded target, xperms of the parent on its parent - no failure)
+
+type test12_t;
+type test12_child_t;
+typebounds test12_t test12_child_t;
+type test12_p_t;
+type test12_c_t;
+typebounds test12_p_t test12_c_t;
+allow test12_p_t test12_t : file ioctl;
+allowxperm test12_p_t test12_t : file ioctl 0x5401;
+allow test12_c_t test12_child_t : file ioctl;
+allowxperm test12_c_t test12_child_t : file ioctl 0x5401;
+
+
+## Test 13 (bounded target, xperm the parent lacks on its parent - fail)
+
+type test13_t;
+type test13_child_t;
+typebounds test13_t test13_child_t;
+type test13_p_t;
+type test13_c_t;
+typebounds test13_p_t test13_c_t;
+allow test13_p_t test13_t : file ioctl;
+allowxperm test13_p_t test13_t : file ioctl 0x5401;
+allow test13_c_t test13_child_t : file ioctl;
+allowxperm test13_c_t test13_child_t : file ioctl 0x5412;
+
+
+## Test 14 (cond - same xperms in the same branch - no failure)
+
+type test14_t;
+type test14_p_t;
+type test14_c_t;
+typebounds test14_p_t test14_c_t;
+allow test14_p_t test14_t : file ioctl;
+allow test14_c_t test14_t : file ioctl;
+if boolean1 {
+	allowxperm test14_p_t test14_t : file ioctl 0x5401;
+	allowxperm test14_c_t test14_t : file ioctl 0x5401;
+}
+
+
+## Test 15 (cond - xperms for the parent in one branch only - fail)
+
+type test15_t;
+type test15_p_t;
+type test15_c_t;
+typebounds test15_p_t test15_c_t;
+allow test15_p_t test15_t : file ioctl;
+allow test15_c_t test15_t : file ioctl;
+if boolean1 {
+	allowxperm test15_p_t test15_t : file ioctl 0x5401;
+}
+
+
+## Test 16 (cond - xperms for the child in one branch only - fail)
+
+type test16_t;
+type test16_p_t;
+type test16_c_t;
+typebounds test16_p_t test16_c_t;
+allow test16_p_t test16_t : file ioctl;
+allowxperm test16_p_t test16_t : file ioctl 0x5401;
+allow test16_c_t test16_t : file ioctl;
+if boolean1 {
+	allowxperm test16_c_t test16_t : file ioctl 0x5401;
+}
+
+
+## Test 17 (cond - matching xperms in both branches - no failure)
+
+type test17_t;
+type test17_p_t;
+type test17_c_t;
+typebounds test17_p_t test17_c_t;
+allow test17_p_t test17_t : file ioctl;
+allow test17_c_t test17_t : file ioctl;
+if boolean1 {
+	allowxperm test17_p_t test17_t : file ioctl 0x5401;
+	allowxperm test17_c_t test17_t : file ioctl 0x5401;
+} else {
+	allowxperm test17_p_t test17_t : file ioctl 0x5412;
+	allowxperm test17_c_t test17_t : file ioctl 0x5412;
+}
+
+
+## Test 18 (cond - xperms of the other branch - fail)
+
+type test18_t;
+type test18_p_t;
+type test18_c_t;
+typebounds test18_p_t test18_c_t;
+allow test18_p_t test18_t : file ioctl;
+allow test18_c_t test18_t : file ioctl;
+if boolean1 {
+	allowxperm test18_p_t test18_t : file ioctl 0x5401;
+	allowxperm test18_c_t test18_t : file ioctl 0x5412;
+} else {
+	allowxperm test18_p_t test18_t : file ioctl 0x5412;
+	allowxperm test18_c_t test18_t : file ioctl 0x5401;
+}
+
+
+## Test 19 (cond - permission and xperm of the parent in a branch - no failure)
+
+type test19_t;
+type test19_p_t;
+type test19_c_t;
+typebounds test19_p_t test19_c_t;
+allow test19_p_t test19_t : file ioctl;
+allowxperm test19_p_t test19_t : file ioctl 0x5401;
+if boolean1 {
+	allow test19_c_t test19_t : file ioctl;
+	allowxperm test19_c_t test19_t : file ioctl 0x5401;
+}
+
+
+## Test 20 (cond - permission and xperm the parent lacks in a branch - fail)
+
+type test20_t;
+type test20_p_t;
+type test20_c_t;
+typebounds test20_p_t test20_c_t;
+allow test20_p_t test20_t : file ioctl;
+allowxperm test20_p_t test20_t : file ioctl 0x5401;
+if boolean1 {
+	allow test20_c_t test20_t : file ioctl;
+	allowxperm test20_c_t test20_t : file ioctl 0x5412;
+}
+
+
+## Test 21 (cond - same xperms from rules in two conditionals - no failure)
+
+attribute test21_a;
+type test21_t;
+type test21_p_t, test21_a;
+type test21_c_t, test21_a;
+typebounds test21_p_t test21_c_t;
+allow test21_a test21_t : file ioctl;
+if boolean1 {
+	allowxperm test21_a test21_t : file ioctl 0x5401;
+}
+if boolean2 {
+	allowxperm test21_a test21_t : file ioctl 0x5412;
+}
+
+
+## Test 22 (cond - xperm the parent lacks in one of two conditionals - fail)
+
+type test22_t;
+type test22_p_t;
+type test22_c_t;
+typebounds test22_p_t test22_c_t;
+allow test22_p_t test22_t : file ioctl;
+allow test22_c_t test22_t : file ioctl;
+if boolean1 {
+	allowxperm test22_p_t test22_t : file ioctl 0x5401;
+	allowxperm test22_c_t test22_t : file ioctl 0x5401;
+}
+if boolean2 {
+	allowxperm test22_c_t test22_t : file ioctl 0x5412;
+}
+
+
+## Test 23 (cond - permission and xperms in two conditionals - no failure)
+
+type test23_t;
+type test23_p_t;
+type test23_c_t;
+typebounds test23_p_t test23_c_t;
+allow test23_p_t test23_t : file ioctl;
+if boolean1 {
+	allow test23_c_t test23_t : file ioctl;
+}
+if boolean2 {
+	allowxperm test23_p_t test23_t : file ioctl 0x5401;
+	allowxperm test23_c_t test23_t : file ioctl 0x5401;
+}
+
+
+########################################
+#
+# Test End
+#
+########################################
+
+
+type sys_isid;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0.c23)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
+sid security gen_context(sys_user:sys_role:sys_isid, s0)
+sid unlabeled gen_context(sys_user:sys_role:sys_isid, s0)
+sid file gen_context(sys_user:sys_role:sys_isid, s0)
+sid port gen_context(sys_user:sys_role:sys_isid, s0)
+sid netif gen_context(sys_user:sys_role:sys_isid, s0)
+sid netmsg gen_context(sys_user:sys_role:sys_isid, s0)
+sid node gen_context(sys_user:sys_role:sys_isid, s0)
+sid devnull gen_context(sys_user:sys_role:sys_isid, s0)
+fs_use_trans devpts gen_context(sys_user:sys_role:sys_isid, s0);
+fs_use_trans devtmpfs gen_context(sys_user:sys_role:sys_isid, s0);
diff --git a/libsepol/tests/test-bounds.c b/libsepol/tests/test-bounds.c
new file mode 100644
index 000000000000..0529711267d2
--- /dev/null
+++ b/libsepol/tests/test-bounds.c
@@ -0,0 +1,205 @@
+#include "test-bounds.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/hierarchy.h>
+#include <sepol/policydb/link.h>
+
+#include <sepol/debug.h>
+#include <sepol/handle.h>
+
+#include <stdarg.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+int bounds_test_init(void)
+{
+	return 0;
+}
+
+int bounds_test_cleanup(void)
+{
+	return 0;
+}
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+/*
+ * The rule of a bounded type that exceeds those of its parent, if any. With
+ * xperms, only its extended permissions do: that is a warning.
+ */
+struct bounds_test {
+	const char *child;
+	const char *target;
+	const char *perm;
+	bool xperms;
+};
+
+/* the warnings of the check */
+static char warnings[1024];
+static unsigned int num_warnings, num_others;
+
+__attribute__((format(printf, 3, 4))) static void
+note_message(void *varg __attribute__((unused)), sepol_handle_t *handle,
+	     const char *fmt, ...)
+{
+	size_t len = strlen(warnings);
+	va_list ap;
+
+	if (sepol_msg_get_level(handle) != SEPOL_MSG_WARN) {
+		num_others++;
+		return;
+	}
+	num_warnings++;
+	va_start(ap, fmt);
+	vsnprintf(warnings + len, sizeof(warnings) - len, fmt, ap);
+	va_end(ap);
+	len = strlen(warnings);
+	snprintf(warnings + len, sizeof(warnings) - len, "\n");
+}
+
+/* One warning for the child, with one rule: that of the test. */
+static bool check_warning(const struct bounds_test *test)
+{
+	char start[128], end[64];
+	const char *rule;
+
+	if (!test->xperms)
+		return num_warnings == 0;
+
+	snprintf(start, sizeof(start), "    %s %s : ", test->child,
+		 test->target);
+	snprintf(end, sizeof(end), " { %s }\n", test->perm);
+	rule = strstr(warnings, start);
+
+	return num_warnings == 2 && strstr(warnings, test->child) < rule &&
+	       rule && strstr(rule, end) &&
+	       strstr(rule, end) + strlen(end) == warnings + strlen(warnings);
+}
+
+static bool check_bad(const policydb_t *p, const struct bounds_test *test,
+		      const type_datum_t *child, const struct avtab_node *bad)
+{
+	const type_datum_t *target;
+	const class_datum_t *class;
+	const perm_datum_t *perm;
+
+	if (!test->target || test->xperms)
+		return !bad;
+
+	if (!bad || bad->next)
+		return false;
+
+	target = hashtab_search(p->p_types.table, test->target);
+	class = p->class_val_to_struct[bad->key.target_class - 1];
+	perm = hashtab_search(class->permissions.table, test->perm);
+
+	return target && perm && bad->key.source_type == child->s.value &&
+	       bad->key.target_type == target->s.value &&
+	       bad->datum.data == UINT32_C(1) << (perm->s.value - 1);
+}
+
+/*
+ * A bounded type that is allowed an extended permission that its parent is
+ * not allowed is warned of. It is not an error as for a permission: the
+ * kernel does not hold extended permissions to the bounds.
+ */
+static void test_bounds_xperms(void)
+{
+	policydb_t basemod, base_expanded;
+	sepol_handle_t *handle;
+	unsigned int i;
+	static const struct bounds_test tests[] = {
+		{ "test1_c_t", "test1_t", "read", false },
+		{ "test2_c_t", "test2_t", "ioctl", true },
+		{ "test3_c_t", NULL, NULL, false },
+		{ "test4_c_t", "test4_t", "ioctl", true },
+		{ "test5_c_t", NULL, NULL, false },
+		{ "test6_c_t", NULL, NULL, false },
+		{ "test7_c_t", "test7_t", "ioctl", true },
+		{ "test8_c_t", NULL, NULL, false },
+		{ "test9_c_t", "test9_t", "nlmsg", true },
+		{ "test10_c_t", NULL, NULL, false },
+		{ "test11_c_t", "test11_1_t", "ioctl", true },
+		{ "test12_c_t", NULL, NULL, false },
+		{ "test13_c_t", "test13_child_t", "ioctl", true },
+		{ "test14_c_t", NULL, NULL, false },
+		{ "test15_c_t", "test15_t", "ioctl", true },
+		{ "test16_c_t", "test16_t", "ioctl", true },
+		{ "test17_c_t", NULL, NULL, false },
+		{ "test18_c_t", "test18_t", "ioctl", true },
+		{ "test19_c_t", NULL, NULL, false },
+		{ "test20_c_t", "test20_t", "ioctl", true },
+		{ "test21_c_t", NULL, NULL, false },
+		{ "test22_c_t", "test22_t", "ioctl", true },
+		{ "test23_c_t", NULL, NULL, false },
+	};
+
+	handle = sepol_handle_create();
+	CU_ASSERT_PTR_NOT_NULL_FATAL(handle);
+	sepol_msg_set_callback(handle, note_message, NULL);
+
+	if (policydb_init(&base_expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-bounds",
+			     "policy.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (expand_module(NULL, &basemod, &base_expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
+		const type_datum_t *child;
+		avtab_ptr_t bad = NULL;
+		int numbad = 0;
+
+		child = hashtab_search(base_expanded.p_types.table,
+				       tests[i].child);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(child);
+		CU_ASSERT_FATAL(child->bounds != 0);
+
+		warnings[0] = '\0';
+		num_warnings = num_others = 0;
+		if (bounds_check_type(handle, &base_expanded, child->s.value,
+				      child->bounds, &bad, &numbad))
+			CU_FAIL_FATAL("Failed to check type bounds");
+
+		CU_ASSERT_EQUAL(numbad,
+				tests[i].target && !tests[i].xperms ? 1 : 0);
+		CU_ASSERT_EQUAL(num_others, 0);
+		if (!check_bad(&base_expanded, &tests[i], child, bad)) {
+			CU_FAIL("bad rules differ from expected");
+			fprintf(stderr, "\n<%s: %d bad rule(s)>\n",
+				tests[i].child, numbad);
+		}
+		if (!check_warning(&tests[i])) {
+			CU_FAIL("warnings differ from expected");
+			fprintf(stderr, "\n<%s: %u line(s) of warnings>\n%s",
+				tests[i].child, num_warnings, warnings);
+		}
+
+		bounds_destroy_bad(bad);
+	}
+
+	policydb_destroy(&basemod);
+	policydb_destroy(&base_expanded);
+	sepol_handle_destroy(handle);
+}
+
+int bounds_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "bounds_xperms", test_bounds_xperms)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
+	return 0;
+}
diff --git a/libsepol/tests/test-bounds.h b/libsepol/tests/test-bounds.h
new file mode 100644
index 000000000000..9baf769b8589
--- /dev/null
+++ b/libsepol/tests/test-bounds.h
@@ -0,0 +1,10 @@
+#ifndef TEST_BOUNDS_H__
+#define TEST_BOUNDS_H__
+
+#include <CUnit/Basic.h>
+
+int bounds_test_init(void);
+int bounds_test_cleanup(void);
+int bounds_add_tests(CU_pSuite suite);
+
+#endif /* TEST_BOUNDS_H__ */
-- 
2.56.1

