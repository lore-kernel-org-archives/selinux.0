Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492085;
	b=kyojeKtJezRnc9F95Nnn6vav0jY98LUQy142YiUBVlGVOVvbzRDjoH+0TpEfQMy5mMIU
	 0v9D/pu8FNimG4UyDqOf14NyWqg80dft9fKYgEzUUn/rdxQK/OpGV5IFW9GY4t9YhfVla
	 YKMvsEpvuVYqaKsKH4JFZEc/rzcUFVACQFJVPso3u2zLRgqoIL9+5HfZO3C0wsgCKsKWe
	 bG4U4t6zbzAs6oKUMYaKGOOUF+P3RMDe5w4AaMVsZNGEhHOJBFABQiTHyvaO9E1z2YKm0
	 kEt7EBsldSSEzvyFma+ZIzWz4u91wKdOoDoHuCgYFiNCFPaGz9nma8SyN+kQMKdbHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZDq/TiWgm7UuFCBqO8HNYr5u4sBqT2JGhizlGDjWr6s=;
	b=IMq3cu+M20EjVjncIWnFiVZlCyHdNgvF0vrLuzSnZ/E5yGjdKvyrVgRF0ylF7dl6YpTk
	 lH4Lh9tZTJ1FR4VdNr1YiUV2z7DnXcUI8WKyoq5U4eBvQchFiPN9dmHTuK2fPhvouH1TK
	 VSLaxtlqxIqWIptr12+D0Ja52HXil0kDZwgUfYjeKp9nw8h1XuVLJYWGmGnfcGCgedZMz
	 hjN4XHLw4hZ6MBQ+ldlO+uDVMf04/UGq6Zq0Qw6ubHFGBxKbdJonjK0npOL8pppJMtX3k
	 v3Swxd07kjiKRyUSwaK5RPFA3ZGNfprZ5OZT7Lrs/vAf/XcCr+Bt9l2L9aGRW3vXHPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5GCG8d9;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA28C606A6A1
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA28C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5GCG8d9
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-953d77ea9dcso658831885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492084; x=1799096884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDq/TiWgm7UuFCBqO8HNYr5u4sBqT2JGhizlGDjWr6s=;
        b=n5GCG8d9D8PPVNuUGVpjFT4YsPxgiX47unJ2avbRtRJXKoSO05WsCZXaBMdNINR3Hs
         i2V33qYX9DWPLa1Ub6KJYPllKWJkNHeQ7wMw/DV2k3triG8tnnDF2qPwDPMjQf2rmtXb
         CzTT8HOj8ud5vZIdkYHBBfAyIxnO/1voEhrFtcQ2BpvoYG4oLAgnXhCpzO+1nGnoarLc
         iX9fhVD0voYP8ijn+80Rnf23ppDuGVHzRKLrqKC9F6h9riTV9IP3pR4+uaiftFPQ2GLr
         A6+iDNk/HwAzL39wf2FxRI7Pa67Qp0WCYwBR3jQvfJe8eG/WmtDJ6LcSn6AfOI6/dIcX
         lngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492084; x=1799096884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZDq/TiWgm7UuFCBqO8HNYr5u4sBqT2JGhizlGDjWr6s=;
        b=lr6iizMDyPZ3RXxJYtveYZGt58Bzx5hREoK/JromMqF3Q72Ryg7GO2u9gxkRkI9e9C
         tu/VPUpYxy2fWs8YxNkYbAM7IRIliVzBoIlRVA6cbmz+h6B3b545lsgr0+47WU3VxnAd
         iiG4Y8SvZIVScumGS4sJBtsrRfGmKYrwAj8LI291M93EDL9SKyovEpHIWObY0LMiLJdt
         GfDFXMB/te06CxUEkilv2CeSC4b7hxQBTHjZeSggev3bllm+2XNgNWWKV7ZbjTfAYiPv
         X3yM2n8baQoiMyMzALkxM71q3AX6B6WrpGJP+ODKc3Titof783XxMVUdlnB55hHxVcdg
         T6ig==
X-Gm-Message-State: AB4q+uG8v9VKD4R0+Xr3Wpr9m3sxEBuX414quF/L87SEupG1OkdQnq84
	Pf83iEaqappEk6HrYBAec10+30HAlL+PtSDKKMLuZlUj7iGy9sMtSPgjRkqrgvxG
X-Gm-Gg: AZFdTZe0QSOzFVEZdGLQ8Id5dFR1F7jfuvSw3rdYiu7mmSZzbdOQZom/EBkxQQDwma9
	QjI+yOhISD1EF5GTk2CU2hayC5ZVTzm6k0r75AKe+Sw5wKtF36LwwPrkRZvbUD//MeF18hO6FdB
	jNcmw5IbXO28aXbrIIozCS1dpO8pPQV7/+09VDopCeJa18ZDglbZ84upRlhjp3/67w3508CuYA4
	pcQ9Dxlx4gYkjTAVkCUiYWQvR6NQnJuW2slh+u4Dqn+T/dBscmK9+/zw6DxtP2Z8gcBkb1cDIhF
	5q7WagGwQTdMTgpvDbAlEVrZhtOxJxprdfwo5lYDhtkQGSkzC4gikXUs4ad5LGOKqMHDquTlhxp
	o1djfbC1Zz2TwX2gCITMb6XMa6j26nJOO+mtaC7oeGXGl3oQdXsTTdSZew/Pzfsq8X0eTsRbTdo
	OBkWNzEf6M8vOmV5aOvJzgoCxp0pPnW08RvJMZ6bVfNGptOyaze06RvrJjpB6AI6DM/drCHI+vp
	jppEbYq42rxP4oTdthbZBJr/b8ZVDyKXbxPSG0DSIQONL0Rav0g5AtsCUmqnD2rvX+MuyjXeAHf
	R9M5uuDsJCLaMIhOXQjRKODb9PuL78JRRiUrUtumNjX4KFfYRxnSYGwCZLS9rs6r7RGTz8JGAPj
	ZwcV9cz/fRlTGSyQ0EpfYOJVM6zA6hdRaqQ6njHCvm+oHvVT0Pv7Sel9so762BukxhrH93DrkUc
	VU9TCXv3volmhgpNu8aVEw+OczQ/PjjPgntGaiL1gzNI+77LBUynAOXlNLDY1Ul2Gp3+p1
X-Received: by 2002:a05:620a:2848:b0:94e:5f64:c994 with SMTP id af79cd13be357-9562c9bb853mr3611498485a.47.1798492083873;
        Mon, 28 Dec 2026 13:08:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:03 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 092/423] libsepol: check neverallowxperm per conditional, not per attribute pair
Date: Mon, 28 Dec 2026 16:00:43 -0500
Message-ID: <20261228210648.3758819-92-stephen.smalley.work@gmail.com>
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

A policy is refused when the two branches of a conditional, or two
rules of one branch, name a type in one rule and an attribute of it
in the other:

    attribute app_domain;
    type app_t, app_domain;
    allow app_t dev_t:file ioctl;
    if (full_access) { allowxperm app_t dev_t:file ioctl 0x5401; }
    else             { allowxperm app_domain dev_t:file ioctl 0x5402; }
    neverallowxperm app_t dev_t:file ioctl 0x5412;

    neverallowxperm on line 14 ... violated by
      allow app_t dev_t:file { ioctl };

In either state of the boolean one allowxperm rule restricts the
ioctls of app_t, and neither allows 0x5412.  The policy builds when
both branches name app_t or both name app_domain.

check_assertion_extended_permissions_avtab() goes over the pairs of
source and target attributes of the two types, and walks the
conditional list inside that loop, with the flags for the branches of
a conditional declared there and only the rules of one pair counted.
The pair of the type then sees one branch and the pair of the
attribute the other, and never both.  The function that reports the
violations is a copy and does the same.

Walk the conditional list once, after the unconditional rules, and
count for each conditional the rules of every pair.

Fixes: 438b16d17799 ("libsepol: add support for xperms in conditional policies")
Reference: ANT-2026-I33VJE6W
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/assertion.c                      | 426 ++++++++----------
 .../test-neverallow/policy_cond_attr.conf     | 140 ++++++
 libsepol/tests/test-neverallow-cond-attr.c    | 106 +++++
 libsepol/tests/test-neverallow-cond-attr.h    |   6 +
 libsepol/tests/test-neverallow.c              |   7 +
 5 files changed, 456 insertions(+), 229 deletions(-)
 create mode 100644 libsepol/tests/policies/test-neverallow/policy_cond_attr.conf
 create mode 100644 libsepol/tests/test-neverallow-cond-attr.c
 create mode 100644 libsepol/tests/test-neverallow-cond-attr.h

diff --git a/libsepol/src/assertion.c b/libsepol/src/assertion.c
index e5c0ba21ddc6..d3e04e5103e0 100644
--- a/libsepol/src/assertion.c
+++ b/libsepol/src/assertion.c
@@ -164,12 +164,12 @@ static void extended_permissions_violated(avtab_extended_perms_t *result,
 	}
 }
 
-static bool match_node_key(const struct avtab_node *node,
-			   const avtab_key_t *key)
+static bool match_node_key(const struct avtab_node *node, uint16_t tclass,
+			   const ebitmap_t *sattr, const ebitmap_t *tattr)
 {
-	return node->key.source_type == key->source_type &&
-	       node->key.target_type == key->target_type &&
-	       node->key.target_class == key->target_class;
+	return node->key.target_class == tclass &&
+	       ebitmap_get_bit(sattr, node->key.source_type - 1) &&
+	       ebitmap_get_bit(tattr, node->key.target_type - 1);
 }
 
 /* Same scenarios of interest as check_assertion_extended_permissions */
@@ -235,147 +235,128 @@ static int report_assertion_extended_permissions(
 					errors++;
 				}
 			}
+		}
+	}
 
-			for (const cond_list_t *cl = p->cond_list; cl;
-			     cl = cl->next) {
-				bool found_true_base = false,
-				     found_true_xperm = false;
-				bool found_false_base = false,
-				     found_false_xperm = false;
-
-				for (const cond_av_list_t *cal = cl->true_list;
-				     cal; cal = cal->next) {
-					node = cal->node; /* node->next is not from the same condition */
-					if (!node)
-						continue;
-
-					if (!match_node_key(node, &tmp_key))
-						continue;
-
-					if (match_any_class_permissions(
-						    narule->perms,
-						    node->key.target_class,
-						    node->datum.data)) {
-						found_true_base = true;
-						continue;
-					}
-
-					if (!(node->key.specified &
-					      AVTAB_XPERMS_ALLOWED))
-						continue;
-
-					xperms = node->datum.xperms;
-					if ((xperms->specified !=
-					     AVTAB_XPERMS_IOCTLFUNCTION) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_IOCTLDRIVER) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_NLMSG))
-						continue;
-					found_true_xperm = true;
-					/* failure on the extended permission check_extended_permissions */
-					if (check_extended_permissions(
-						    narule->xperms, xperms)) {
-						char *permstring;
-
-						extended_permissions_violated(
-							&error, narule->xperms,
-							xperms);
-						permstring =
-							sepol_extended_perms_to_string(
-								&error);
-
-						ERR(handle,
-						    "neverallowxperm on line %lu of %s (or line %lu of %s) violated by\n"
-						    "  allowxperm %s %s:%s %s;",
-						    narule->source_line,
-						    narule->source_filename,
-						    narule->line,
-						    policy_name(p),
-						    p->p_type_val_to_name[i],
-						    p->p_type_val_to_name[j],
-						    p->p_class_val_to_name
-							    [curperm->tclass -
-							     1],
-						    permstring ?:
-							    "<format-failure>");
-
-						free(permstring);
-						errors++;
-					}
-				}
+	/* one conditional may spread its rules over several attribute pairs */
+	for (const cond_list_t *cl = p->cond_list; cl; cl = cl->next) {
+		bool found_true_base = false, found_true_xperm = false;
+		bool found_false_base = false, found_false_xperm = false;
 
-				for (const cond_av_list_t *cal = cl->false_list;
-				     cal; cal = cal->next) {
-					node = cal->node; /* node->next is not from the same condition */
-					if (!node)
-						continue;
-
-					if (!match_node_key(node, &tmp_key))
-						continue;
-
-					if (match_any_class_permissions(
-						    narule->perms,
-						    node->key.target_class,
-						    node->datum.data)) {
-						found_false_base = true;
-						continue;
-					}
-
-					if (!(node->key.specified &
-					      AVTAB_XPERMS_ALLOWED))
-						continue;
-
-					xperms = node->datum.xperms;
-					if ((xperms->specified !=
-					     AVTAB_XPERMS_IOCTLFUNCTION) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_IOCTLDRIVER) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_NLMSG))
-						continue;
-					found_false_xperm = true;
-					/* failure on the extended permission check_extended_permissions */
-					if (check_extended_permissions(
-						    narule->xperms, xperms)) {
-						char *permstring;
-
-						extended_permissions_violated(
-							&error, narule->xperms,
-							xperms);
-						permstring =
-							sepol_extended_perms_to_string(
-								&error);
-
-						ERR(handle,
-						    "neverallowxperm on line %lu of %s (or line %lu of %s) violated by\n"
-						    "  allowxperm %s %s:%s %s;",
-						    narule->source_line,
-						    narule->source_filename,
-						    narule->line,
-						    policy_name(p),
-						    p->p_type_val_to_name[i],
-						    p->p_type_val_to_name[j],
-						    p->p_class_val_to_name
-							    [curperm->tclass -
-							     1],
-						    permstring ?:
-							    "<format-failure>");
-
-						free(permstring);
-						errors++;
-					}
-				}
+		for (const cond_av_list_t *cal = cl->true_list; cal;
+		     cal = cal->next) {
+			node = cal->node; /* node->next is not from the same condition */
+			if (!node)
+				continue;
+
+			if (!match_node_key(node, k->target_class, sattr,
+					    tattr))
+				continue;
+
+			if (match_any_class_permissions(narule->perms,
+							node->key.target_class,
+							node->datum.data)) {
+				found_true_base = true;
+				continue;
+			}
+
+			if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+				continue;
+
+			xperms = node->datum.xperms;
+			if ((xperms->specified != AVTAB_XPERMS_IOCTLFUNCTION) &&
+			    (xperms->specified != AVTAB_XPERMS_IOCTLDRIVER) &&
+			    (xperms->specified != AVTAB_XPERMS_NLMSG))
+				continue;
+			found_true_xperm = true;
+			/* failure on the extended permission check_extended_permissions */
+			if (check_extended_permissions(narule->xperms,
+						       xperms)) {
+				char *permstring;
+
+				extended_permissions_violated(
+					&error, narule->xperms, xperms);
+				permstring =
+					sepol_extended_perms_to_string(&error);
+
+				ERR(handle,
+				    "neverallowxperm on line %lu of %s (or line %lu of %s) violated by\n"
+				    "  allowxperm %s %s:%s %s;",
+				    narule->source_line,
+				    narule->source_filename, narule->line,
+				    policy_name(p),
+				    p->p_type_val_to_name[node->key.source_type -
+							  1],
+				    p->p_type_val_to_name[node->key.target_type -
+							  1],
+				    p->p_class_val_to_name[curperm->tclass - 1],
+				    permstring ?: "<format-failure>");
+
+				free(permstring);
+				errors++;
+			}
+		}
+
+		for (const cond_av_list_t *cal = cl->false_list; cal;
+		     cal = cal->next) {
+			node = cal->node; /* node->next is not from the same condition */
+			if (!node)
+				continue;
+
+			if (!match_node_key(node, k->target_class, sattr,
+					    tattr))
+				continue;
+
+			if (match_any_class_permissions(narule->perms,
+							node->key.target_class,
+							node->datum.data)) {
+				found_false_base = true;
+				continue;
+			}
+
+			if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+				continue;
+
+			xperms = node->datum.xperms;
+			if ((xperms->specified != AVTAB_XPERMS_IOCTLFUNCTION) &&
+			    (xperms->specified != AVTAB_XPERMS_IOCTLDRIVER) &&
+			    (xperms->specified != AVTAB_XPERMS_NLMSG))
+				continue;
+			found_false_xperm = true;
+			/* failure on the extended permission check_extended_permissions */
+			if (check_extended_permissions(narule->xperms,
+						       xperms)) {
+				char *permstring;
 
-				if (found_true_xperm && found_false_xperm)
-					found_xperm = true;
-				else if (conditional && ((found_true_base &&
-							  !found_true_xperm) ||
-							 (found_false_base &&
-							  !found_false_xperm)))
-					found_cond_conflict = true;
+				extended_permissions_violated(
+					&error, narule->xperms, xperms);
+				permstring =
+					sepol_extended_perms_to_string(&error);
+
+				ERR(handle,
+				    "neverallowxperm on line %lu of %s (or line %lu of %s) violated by\n"
+				    "  allowxperm %s %s:%s %s;",
+				    narule->source_line,
+				    narule->source_filename, narule->line,
+				    policy_name(p),
+				    p->p_type_val_to_name[node->key.source_type -
+							  1],
+				    p->p_type_val_to_name[node->key.target_type -
+							  1],
+				    p->p_class_val_to_name[curperm->tclass - 1],
+				    permstring ?: "<format-failure>");
+
+				free(permstring);
+				errors++;
 			}
 		}
+
+		if (found_true_xperm && found_false_xperm)
+			found_xperm = true;
+		else if (conditional &&
+			 ((found_true_base && !found_true_xperm) ||
+			  (found_false_base && !found_false_xperm)))
+			found_cond_conflict = true;
 	}
 
 	if ((!found_xperm && !conditional) || found_cond_conflict) {
@@ -577,99 +558,86 @@ static bool check_assertion_extended_permissions_avtab(
 					    neverallow_xperms, xperms))
 					return true;
 			}
+		}
+	}
 
-			for (const cond_list_t *cl = p->cond_list; cl;
-			     cl = cl->next) {
-				bool found_true_base = false,
-				     found_true_xperm = false;
-				bool found_false_base = false,
-				     found_false_xperm = false;
-
-				for (const cond_av_list_t *cal = cl->true_list;
-				     cal; cal = cal->next) {
-					node = cal->node; /* node->next is not from the same condition */
-					if (!node)
-						continue;
-
-					if (!match_node_key(node, &tmp_key))
-						continue;
-
-					if ((node->key.specified &
-					     AVTAB_ALLOWED) &&
-					    match_any_class_permissions(
-						    narule->perms,
-						    node->key.target_class,
-						    node->datum.data)) {
-						found_true_base = true;
-						continue;
-					}
-
-					if (!(node->key.specified &
-					      AVTAB_XPERMS_ALLOWED))
-						continue;
-
-					xperms = node->datum.xperms;
-
-					if ((xperms->specified !=
-					     AVTAB_XPERMS_IOCTLFUNCTION) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_IOCTLDRIVER) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_NLMSG))
-						continue;
-					found_true_xperm = true;
-					if (check_extended_permissions(
-						    neverallow_xperms, xperms))
-						return true;
-				}
+	/* one conditional may spread its rules over several attribute pairs */
+	for (const cond_list_t *cl = p->cond_list; cl; cl = cl->next) {
+		bool found_true_base = false, found_true_xperm = false;
+		bool found_false_base = false, found_false_xperm = false;
 
-				for (const cond_av_list_t *cal = cl->false_list;
-				     cal; cal = cal->next) {
-					node = cal->node; /* node->next is not from the same condition */
-					if (!node)
-						continue;
-
-					if (!match_node_key(node, &tmp_key))
-						continue;
-
-					if ((node->key.specified &
-					     AVTAB_ALLOWED) &&
-					    match_any_class_permissions(
-						    narule->perms,
-						    node->key.target_class,
-						    node->datum.data)) {
-						found_false_base = true;
-						continue;
-					}
-
-					if (!(node->key.specified &
-					      AVTAB_XPERMS_ALLOWED))
-						continue;
-
-					xperms = node->datum.xperms;
-
-					if ((xperms->specified !=
-					     AVTAB_XPERMS_IOCTLFUNCTION) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_IOCTLDRIVER) &&
-					    (xperms->specified !=
-					     AVTAB_XPERMS_NLMSG))
-						continue;
-					found_false_xperm = true;
-					if (check_extended_permissions(
-						    neverallow_xperms, xperms))
-						return true;
-				}
+		for (const cond_av_list_t *cal = cl->true_list; cal;
+		     cal = cal->next) {
+			node = cal->node; /* node->next is not from the same condition */
+			if (!node)
+				continue;
+
+			if (!match_node_key(node, k->target_class, sattr,
+					    tattr))
+				continue;
+
+			if ((node->key.specified & AVTAB_ALLOWED) &&
+			    match_any_class_permissions(narule->perms,
+							node->key.target_class,
+							node->datum.data)) {
+				found_true_base = true;
+				continue;
+			}
+
+			if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+				continue;
 
-				if (found_true_xperm && found_false_xperm)
-					found_xperm = true;
-				else if (conditional && ((found_true_base &&
-							  !found_true_xperm) ||
-							 (found_false_base &&
-							  !found_false_xperm)))
-					found_cond_conflict = true;
+			xperms = node->datum.xperms;
+
+			if ((xperms->specified != AVTAB_XPERMS_IOCTLFUNCTION) &&
+			    (xperms->specified != AVTAB_XPERMS_IOCTLDRIVER) &&
+			    (xperms->specified != AVTAB_XPERMS_NLMSG))
+				continue;
+			found_true_xperm = true;
+			if (check_extended_permissions(neverallow_xperms,
+						       xperms))
+				return true;
+		}
+
+		for (const cond_av_list_t *cal = cl->false_list; cal;
+		     cal = cal->next) {
+			node = cal->node; /* node->next is not from the same condition */
+			if (!node)
+				continue;
+
+			if (!match_node_key(node, k->target_class, sattr,
+					    tattr))
+				continue;
+
+			if ((node->key.specified & AVTAB_ALLOWED) &&
+			    match_any_class_permissions(narule->perms,
+							node->key.target_class,
+							node->datum.data)) {
+				found_false_base = true;
+				continue;
 			}
+
+			if (!(node->key.specified & AVTAB_XPERMS_ALLOWED))
+				continue;
+
+			xperms = node->datum.xperms;
+
+			if ((xperms->specified != AVTAB_XPERMS_IOCTLFUNCTION) &&
+			    (xperms->specified != AVTAB_XPERMS_IOCTLDRIVER) &&
+			    (xperms->specified != AVTAB_XPERMS_NLMSG))
+				continue;
+			found_false_xperm = true;
+			if (check_extended_permissions(neverallow_xperms,
+						       xperms))
+				return true;
 		}
+
+		if (found_true_xperm && found_false_xperm)
+			found_xperm = true;
+		else if (conditional &&
+			 ((found_true_base && !found_true_xperm) ||
+			  (found_false_base && !found_false_xperm)))
+			found_cond_conflict = true;
 	}
 
 	return (!conditional && !found_xperm) || found_cond_conflict;
diff --git a/libsepol/tests/policies/test-neverallow/policy_cond_attr.conf b/libsepol/tests/policies/test-neverallow/policy_cond_attr.conf
new file mode 100644
index 000000000000..6917c4c3d72a
--- /dev/null
+++ b/libsepol/tests/policies/test-neverallow/policy_cond_attr.conf
@@ -0,0 +1,140 @@
+class file
+
+sid kernel
+
+class file { ioctl read }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( h1 dom h2 );
+')
+
+bool boolean1 false;
+
+# The target is never self: a rule on an attribute with self as target is
+# expanded to the member types, so no attribute would be left to test.
+attribute dev_a;
+type dev_t, dev_a;
+
+
+## Test 1 (source type in one branch, its attribute in the other - no failure)
+
+attribute test1_a;
+type test1_t, test1_a;
+allow test1_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test1_t dev_t : file ioctl 0x1;
+} else {
+	allowxperm test1_a dev_t : file ioctl 0x2;
+}
+neverallowxperm test1_t dev_t : file ioctl 0x4;  # nofail
+
+
+## Test 2 (target attribute in one branch, its type in the other - no failure)
+
+type test2_t;
+allow test2_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test2_t dev_a : file ioctl 0x1;
+} else {
+	allowxperm test2_t dev_t : file ioctl 0x2;
+}
+neverallowxperm test2_t dev_t : file ioctl 0x4;  # nofail
+
+
+## Test 3 (true branch: base on the attribute, xperm on the type - no failure)
+
+attribute test3_a;
+type test3_t, test3_a;
+if boolean1 {
+	allow test3_a dev_t : file ioctl;
+	allowxperm test3_t dev_t : file ioctl 0x1;
+}
+neverallowxperm test3_t dev_t : file ioctl 0x4;  # nofail
+
+
+## Test 4 (false branch: base on type, xperm on target attribute - no failure)
+
+type test4_t;
+if boolean1 {
+	allow test4_t dev_t : file read;
+} else {
+	allow test4_t dev_t : file ioctl;
+	allowxperm test4_t dev_a : file ioctl 0x1;
+}
+neverallowxperm test4_t dev_t : file ioctl 0x4;  # nofail
+
+
+## Test 5 (forbidden value allowed on the attributes in the true branch - fail)
+
+attribute test5_a;
+type test5_t, test5_a;
+allow test5_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test5_a dev_a : file ioctl 0x1;
+} else {
+	allowxperm test5_t dev_t : file ioctl 0x2;
+}
+neverallowxperm test5_t dev_t : file ioctl 0x1;
+
+
+## Test 6 (forbidden value allowed on the attributes in the false branch - fail)
+
+attribute test6_a;
+type test6_t, test6_a;
+allow test6_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test6_t dev_t : file ioctl 0x1;
+} else {
+	allowxperm test6_a dev_a : file ioctl 0x2;
+}
+neverallowxperm test6_t dev_t : file ioctl 0x2;
+
+
+## Test 7 (type and attribute rules share one branch, the other has none - fail)
+
+attribute test7_a;
+type test7_t, test7_a;
+allow test7_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test7_t dev_t : file ioctl 0x1;
+	allowxperm test7_a dev_t : file ioctl 0x2;
+}
+neverallowxperm test7_t dev_t : file ioctl 0x4;
+
+
+## Test 8 (the attribute in the false branch does not contain the type - fail)
+
+attribute test8_a;
+type test8_t;
+type test8_other_t, test8_a;
+allow test8_t dev_t : file ioctl;
+if boolean1 {
+	allowxperm test8_t dev_t : file ioctl 0x1;
+} else {
+	allowxperm test8_a dev_t : file ioctl 0x2;
+}
+neverallowxperm test8_t dev_t : file ioctl 0x4;
+
+
+## Test 9 (base on attribute in one branch, xperm on type in the other - fail)
+
+attribute test9_a;
+type test9_t, test9_a;
+if boolean1 {
+	allow test9_a dev_t : file ioctl;
+} else {
+	allowxperm test9_t dev_t : file ioctl 0x1;
+}
+neverallowxperm test9_t dev_t : file ioctl 0x4;
+
+
+type sys_isid;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-neverallow-cond-attr.c b/libsepol/tests/test-neverallow-cond-attr.c
new file mode 100644
index 000000000000..f07102f9e3f3
--- /dev/null
+++ b/libsepol/tests/test-neverallow-cond-attr.c
@@ -0,0 +1,106 @@
+#include "test-neverallow-cond-attr.h"
+
+#include "helpers.h"
+
+#include <sepol/debug.h>
+#include <sepol/policydb/link.h>
+#include <sepol/policydb/expand.h>
+
+#include <stdarg.h>
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+static char last_msg[512];
+
+__attribute__((format(printf, 3, 4))) static void
+msg_handler(void *varg __attribute__((unused)),
+	    sepol_handle_t *handle __attribute__((unused)), const char *fmt,
+	    ...)
+{
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(last_msg, sizeof(last_msg), fmt, ap);
+	va_end(ap);
+}
+
+static const avrule_t *find_neverallow(const policydb_t *p, const char *source)
+{
+	const type_datum_t *type = hashtab_search(p->p_types.table, source);
+	const avrule_t *rule;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+
+	for (rule = p->global->branch_list->avrules; rule; rule = rule->next) {
+		if (ebitmap_get_bit(&rule->stypes.types, type->s.value - 1))
+			break;
+	}
+
+	return rule;
+}
+
+/*
+ * Within one conditional, the rules for a source and target type may name
+ * the types themselves or any attribute the types belong to.
+ */
+void test_neverallow_cond_attr(void)
+{
+	policydb_t basemod, base_expanded;
+	sepol_handle_t *handle;
+	static const struct {
+		const char *source;
+		const char *violation;
+	} tests[] = {
+		{ "test1_t", NULL },
+		{ "test2_t", NULL },
+		{ "test3_t", NULL },
+		{ "test4_t", NULL },
+		{ "test5_t", "allowxperm test5_a dev_a:file ioctl { 0x1 };" },
+		{ "test6_t", "allowxperm test6_a dev_a:file ioctl { 0x2 };" },
+		{ "test7_t", "allow test7_t dev_t:file { ioctl };" },
+		{ "test8_t", "allow test8_t dev_t:file { ioctl };" },
+		{ "test9_t", "allow test9_t dev_t:file { ioctl };" },
+	};
+
+	if (policydb_init(&base_expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-neverallow",
+			     "policy_cond_attr.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (expand_module(NULL, &basemod, &base_expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	if ((handle = sepol_handle_create()) == NULL)
+		CU_FAIL_FATAL("Failed to initialize handle");
+
+	sepol_msg_set_callback(handle, msg_handler, NULL);
+
+	for (size_t i = 0; i < ARRAY_SIZE(tests); i++) {
+		const avrule_t *rule =
+			find_neverallow(&base_expanded, tests[i].source);
+		const int expected = tests[i].violation ? 1 : 0;
+
+		CU_ASSERT_PTR_NOT_NULL_FATAL(rule);
+		CU_ASSERT_EQUAL(check_assertion(&base_expanded, rule),
+				expected);
+		CU_ASSERT_EQUAL(report_assertion_failures(handle,
+							  &base_expanded, rule),
+				expected);
+		if (tests[i].violation)
+			CU_ASSERT_PTR_NOT_NULL(
+				strstr(last_msg, tests[i].violation));
+	}
+
+	sepol_handle_destroy(handle);
+	policydb_destroy(&basemod);
+	policydb_destroy(&base_expanded);
+}
diff --git a/libsepol/tests/test-neverallow-cond-attr.h b/libsepol/tests/test-neverallow-cond-attr.h
new file mode 100644
index 000000000000..905fbb48dc5c
--- /dev/null
+++ b/libsepol/tests/test-neverallow-cond-attr.h
@@ -0,0 +1,6 @@
+#ifndef TEST_NEVERALLOW_COND_ATTR_H__
+#define TEST_NEVERALLOW_COND_ATTR_H__
+
+void test_neverallow_cond_attr(void);
+
+#endif /* TEST_NEVERALLOW_COND_ATTR_H__ */
diff --git a/libsepol/tests/test-neverallow.c b/libsepol/tests/test-neverallow.c
index 38fb4d2bcbbb..885cc13ed5c5 100644
--- a/libsepol/tests/test-neverallow.c
+++ b/libsepol/tests/test-neverallow.c
@@ -4,6 +4,7 @@
 
 #include "helpers.h"
 #include "test-common.h"
+#include "test-neverallow-cond-attr.h"
 
 #include <sepol/debug.h>
 #include <sepol/policydb/link.h>
@@ -447,5 +448,11 @@ int neverallow_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "neverallow_cond_attr",
+				test_neverallow_cond_attr)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	return 0;
 }
-- 
2.56.1

