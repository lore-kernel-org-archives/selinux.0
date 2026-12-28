Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492162;
	b=jhmOw6VQORi763lK91cIkGk+Yq/bysOX4Ub7VP6SvDZtOJYFRrCQKW5lJKRokESB45mW
	 2Uc3cGYqOKH873MSg/8YpFLGmq1PMaH0Y9ZkXTT8YxsHjrBZrFQsXbsKHA986XgF0whnV
	 JkjjliGzMPqWlNmyMm+OUfyGozlZz/xL9qibCj7aJc18doP5YXJ96AwPgwfElUgtgU9qC
	 zoMWMHFRc6KX7zg0l8+mQbB8hxQMdQXIo1iOAFr+hCtsvyvB1R3Wqz1a830VsZllzCrvm
	 E+Xv0in9KCzbSdHahvFIvtM3ETONZe6yLdSoH2UYJKbhgkYCW4jw6FPf5fk92qL448w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6rCF5HWglmLUU/vsrWANyQ5XxuazNeWBEuczKfxe/zg=;
	b=VRoQet9Q4a5JgISY37XSyFk7NhgzPVT5i4u7ZTI7utxvM8GodkxK1vM6NPKhFTx+vDvd
	 LrGEHfDMD69IFnkVPKjzv/+nE/84+iyPOf1TLyft3enDuXW/jj+slF1Hf2SqVl2q/Dv09
	 iJ4Dsf40ykBkTwuB1hKtZ5qKkBGQzzcUxW2CVFvEFpKRRyf2CDwutmheFAUD5KnNjDvya
	 oU+8VRUz/KrElnyr8bb6GAq02o9A865fj68h9jeMSiGNRqrUQEPno/J2WbmZfD+rNgp7b
	 2hl6+5Nq6RjzoN6ag3f59Ds9vAUYcVw1l7DhgRt/UxWiHb/CLtosju9v/KnUxD21LDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0wsJmX2;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD088606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD088606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0wsJmX2
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b0361b7cfso551681385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492161; x=1799096961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6rCF5HWglmLUU/vsrWANyQ5XxuazNeWBEuczKfxe/zg=;
        b=z0wsJmX2N3KQqPkisLaslo/Xo2wsBez11M84+kjRXJIPxxy9Rf9aTFYMPQP038nQ78
         qXI2DA2GwMeDue+vZ9urUaNtszzypAnfG7V3py1ccuYQ8q/JXFTiam9xg0SArLMSjB4N
         u4xTc5Gh7U8p4uu7b/fnQUtGgk6hpecBzd5TwZFNpbtayTSZ261R38FhxK0kU5AEfzJg
         8Z0gkzcxMZOuq6B105jK1LUnK7ZUIazoGL7DLSX6i3mNEj1IPqj4Ydnv7LDp25WVZ/n5
         qfL3ExTOB6iQ8jcldRQErCXl6y1NAnDF8xyNW9SgSEjSuJAC2vqmnJzIFwz3o+Cpb6+6
         MfrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492161; x=1799096961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6rCF5HWglmLUU/vsrWANyQ5XxuazNeWBEuczKfxe/zg=;
        b=VcfxUGxQvSx7hrHq1OG+yJOYmuy5UL0oU6MZh3TXwfml95R000H/a0il937VFItem6
         hFqz0WuHJM5Aauc0CPpeoBHvocHqCZJgvWSHRLm1bh+Zo4G3ysFqdSycAMqmQSFsaGMI
         4IyCcB2y4lkvdJodIJX7LV213DWgjI8oFCV6yJMZFwJTUWDLH0+O5iCep2KD2zQn7VVy
         STN3qqSGWV/caHdLc1aXEBjN8UpcE66I5QMjEodH29x7R9GowmC5OWCYeZVgpmV6ZaUr
         zH4zrfaMLwR8gRTUrovZgstzedjguN+/66EwFutLNJMTv2XUugfeFOBBCPzGMBkc5gZZ
         /h2g==
X-Gm-Message-State: AB4q+uHsvhVIZAromW+MbnrroqnC9TMjcm/0acCbiQdjpC0Ffw0o19wI
	M962h8TuSsrUg6xCRY2abh491Xr8wAVWq8hWUU5WBb63/WARsebEhIc2RPu7pQwi
X-Gm-Gg: AZFdTZfCZAIY+c5WSVQl3jlL6haUccntX5PJCeSl2zOnJnBA3ZU6F5kH0gyGGOGMHYp
	6oaFejoox1SlSSmQK/XGJ7UuvY9JBLYdj+YlJCvqSoUxiNiIiHAn+AprZ7zZnY7zTW6NuV3JRIw
	Geb8eD+Dz77Hynnvz/l5DkIsYAA1JI5R8jBbiG8b4VjZxVcPJLFiZmcJbWo4WlgLdh9bq81ZKwR
	MmiM/+Ab0XZlggjkmLsRTqwsVnsYKvPEX6O5Xf+SSJxVajQ9n4i6cGKT/Bqho7+1BZsZlkL/sKj
	t9vClreaWcRBr/gRuCo7ks3eBMmY987oyY0FG3bnAW+7u79/YNE+GJwjbes786iWV7IIoLpaBE8
	su9cSU0SFCxBwuDEzKXFpP3ggtHgTa55SJ/Dp5sMrA8AxcwqCfbYRjBwaSD80NesPVd8hvDAkYs
	oFPUpYm/39oLXsZCyQgqO0qlkAbd92BD8/JaL1YLAfftmOldJSTctjwxphuqi6CQGCn3rUIQ8iz
	4CbIpVAQSp9mDUDk4qRdWMW1g5zZMiSwmtshKve40FWHgv5HR7+nyO1pzOQepqnLbun5GHasY3k
	ZIpzC0CeCZvBfvbKoWabeLC7h0nC5JS+bOx70tBuaiD751ykmoAHt2y2NoIq+B/HdVr7VMXE2dM
	Oo6hUG2xz7Nt0XBiJsCyFRnMVVL+SrPWXmXArhwUdJj7JH11WWliHLyn0Ilr/Z+HUup7Yy1flG1
	GeuQJ5octMKS5DCBM+0k8jHxrHldNpiRKgNPjrxZyOH0XCSew1OOzcOFj1FjigC0bN1T6Uc2mnh
	27yb4QZXipMQMejlsY=
X-Received: by 2002:a05:620a:1714:b0:94e:54ca:277d with SMTP id af79cd13be357-9562a6c5babmr4021158085a.16.1798492160722;
        Mon, 28 Dec 2026 13:09:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 220/423] libsepol/cil: resolve anonymous call arguments where the call is
Date: Mon, 28 Dec 2026 16:02:51 -0500
Message-ID: <20261228210648.3758819-220-stephen.smalley.work@gmail.com>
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

The names in an anonymous argument of a call can get the meaning that
they have for the macro and not the one they have at the call:

    (block lib
        (classmap ops (use))
        (classmapping ops use (file (read write execute)))
        (macro grant ((type T) (classpermission P))
            (allow T data_t P)))
    (block app
        (classmap ops (use))
        (classmapping ops use (file (read)))
        (classpermission perms)
        (classpermissionset perms (ops (use)))
        (call lib.grant (a_t perms))         ; read
        (call lib.grant (b_t (ops (use)))))  ; read, write and execute

The same goes for the levels and category sets that an anonymous
level, level range or category set names, and for a name that a
parameter of the macro has as well.  Nothing is reported.

cil_resolve_call_args() resolves the named arguments, starting at the
call, and leaves the anonymous ones to the first statement of the
macro that uses the parameter, which starts at that statement: the
parameters and the namespace of the macro then come before the
namespace of the call.

Resolve the anonymous arguments at the call, each kind in the pass
that resolves the named kind: category sets in CIL_PASS_MLS, the
others in CIL_PASS_MISC3.  A call is visited before what it holds, so
they are resolved before the macro uses them; they are no longer
resolved at the places of use.  The call also resets them when an
optional is disabled and the tree is resolved again, which until now
was done for class permissions only.

As for a named argument, an anonymous argument is now resolved also
when the macro does not use the parameter, and a name that only the
namespace of the macro declares is not found.

Not changed: a name in an anonymous argument still resolves to a
declaration in the body of the macro that is called, which commit
aa8ac8ffafb9 ("libsepol/cil: Do not resolve arguments to declarations
in the call") prevents for named arguments.

Reference: ANT-2026-RDIBJ4LA
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_reset_ast.c    |  46 +++-
 libsepol/cil/src/cil_resolve_ast.c  | 153 +++++------
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-call-args.c | 381 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-call-args.h |  10 +
 5 files changed, 519 insertions(+), 73 deletions(-)
 create mode 100644 libsepol/tests/test-cil-call-args.c
 create mode 100644 libsepol/tests/test-cil-call-args.h

diff --git a/libsepol/cil/src/cil_reset_ast.c b/libsepol/cil/src/cil_reset_ast.c
index 8e3c576c1bfa..15a31c9eaa9e 100644
--- a/libsepol/cil/src/cil_reset_ast.c
+++ b/libsepol/cil/src/cil_reset_ast.c
@@ -488,6 +488,48 @@ static void cil_reset_booleanif(struct cil_booleanif *bif)
 	cil_list_destroy(&bif->datum_expr, CIL_FALSE);
 }
 
+/*
+ * Anonymous arguments are resolved at the call and not where the macro uses
+ * them, so they have to be reset at the call as well. Named arguments are
+ * resolved again in CIL_PASS_CALL2.
+ */
+static void cil_reset_call(struct cil_call *call)
+{
+	struct cil_list_item *item;
+
+	if (call->args == NULL) {
+		return;
+	}
+
+	cil_list_for_each(item, call->args) {
+		struct cil_args *arg = item->data;
+
+		if (arg->arg_str != NULL || arg->arg == NULL) {
+			continue;
+		}
+
+		switch (arg->flavor) {
+		case CIL_CATSET:
+			cil_reset_catset((struct cil_catset *)arg->arg);
+			break;
+		case CIL_LEVEL:
+			cil_reset_level((struct cil_level *)arg->arg);
+			break;
+		case CIL_LEVELRANGE:
+			cil_reset_levelrange((struct cil_levelrange *)arg->arg);
+			break;
+		case CIL_CLASSPERMISSION: {
+			struct cil_classpermission *cp =
+				(struct cil_classpermission *)arg->arg;
+			cil_reset_classperms_list(cp->classperms);
+			break;
+		}
+		default:
+			break;
+		}
+	}
+}
+
 static int __cil_reset_node(struct cil_tree_node *node,
 			    __attribute__((unused)) uint32_t *finished,
 			    __attribute__((unused)) void *extra_args)
@@ -655,8 +697,10 @@ static int __cil_reset_node(struct cil_tree_node *node,
 		cil_reset_ordered(node->data);
 		break;
 	case CIL_TUNABLEIF:
-	case CIL_CALL:
 		break; /* Not effected by optional block disabling */
+	case CIL_CALL:
+		cil_reset_call(node->data);
+		break;
 	case CIL_MACRO:
 		break; /* Nothing to reset */
 	default:
diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 4bae0ea6cfa6..63047ce8e96a 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -181,15 +181,6 @@ static int cil_resolve_classperms_set(struct cil_tree_node *current,
 	}
 	cp_set->set = (struct cil_classpermission *)datum;
 
-	/* This could be an anonymous classpermission */
-	if (datum->name == NULL) {
-		rc = cil_resolve_classperms_list(current,
-						 cp_set->set->classperms, db);
-		if (rc != SEPOL_OK) {
-			goto exit;
-		}
-	}
-
 	return SEPOL_OK;
 
 exit:
@@ -845,15 +836,6 @@ int cil_resolve_rangetransition(struct cil_tree_node *current,
 			goto exit;
 		}
 		rangetrans->range = (struct cil_levelrange *)range_datum;
-
-		/* This could still be an anonymous levelrange even if range_str is set, if range_str is a param_str*/
-		if (rangetrans->range->datum.name == NULL) {
-			rc = cil_resolve_levelrange(current, rangetrans->range,
-						    db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else {
 		rc = cil_resolve_levelrange(current, rangetrans->range, db);
 		if (rc != SEPOL_OK) {
@@ -1043,14 +1025,6 @@ int cil_resolve_userlevel(struct cil_tree_node *current, struct cil_db *db)
 		}
 		usrlvl->level = (struct cil_level *)lvl_datum;
 		user->dftlevel = usrlvl->level;
-
-		/* This could still be an anonymous level even if level_str is set, if level_str is a param_str*/
-		if (user->dftlevel->datum.name == NULL) {
-			rc = cil_resolve_level(current, user->dftlevel, db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (usrlvl->level != NULL) {
 		rc = cil_resolve_level(current, usrlvl->level, db);
 		if (rc != SEPOL_OK) {
@@ -1100,14 +1074,6 @@ int cil_resolve_userrange(struct cil_tree_node *current, struct cil_db *db)
 		}
 		userrange->range = (struct cil_levelrange *)range_datum;
 		user->range = userrange->range;
-
-		/* This could still be an anonymous levelrange even if levelrange_str is set, if levelrange_str is a param_str*/
-		if (user->range->datum.name == NULL) {
-			rc = cil_resolve_levelrange(current, user->range, db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (userrange->range != NULL) {
 		rc = cil_resolve_levelrange(current, userrange->range, db);
 		if (rc != SEPOL_OK) {
@@ -1182,15 +1148,6 @@ int cil_resolve_selinuxuser(struct cil_tree_node *current, struct cil_db *db)
 			goto exit;
 		}
 		selinuxuser->range = (struct cil_levelrange *)lvlrange_datum;
-
-		/* This could still be an anonymous levelrange even if range_str is set, if range_str is a param_str*/
-		if (selinuxuser->range->datum.name == NULL) {
-			rc = cil_resolve_levelrange(current, selinuxuser->range,
-						    db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (selinuxuser->range != NULL) {
 		rc = cil_resolve_levelrange(current, selinuxuser->range, db);
 		if (rc != SEPOL_OK) {
@@ -1832,14 +1789,6 @@ int cil_resolve_levelrange(struct cil_tree_node *current,
 			goto exit;
 		}
 		lvlrange->low = (struct cil_level *)low_datum;
-
-		/* This could still be an anonymous level even if low_str is set, if low_str is a param_str */
-		if (lvlrange->low->datum.name == NULL) {
-			rc = cil_resolve_level(current, lvlrange->low, db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (lvlrange->low != NULL) {
 		rc = cil_resolve_level(current, lvlrange->low, db);
 		if (rc != SEPOL_OK) {
@@ -1854,14 +1803,6 @@ int cil_resolve_levelrange(struct cil_tree_node *current,
 			goto exit;
 		}
 		lvlrange->high = (struct cil_level *)high_datum;
-
-		/* This could still be an anonymous level even if high_str is set, if high_str is a param_str */
-		if (lvlrange->high->datum.name == NULL) {
-			rc = cil_resolve_level(current, lvlrange->high, db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (lvlrange->high != NULL) {
 		rc = cil_resolve_level(current, lvlrange->high, db);
 		if (rc != SEPOL_OK) {
@@ -1988,15 +1929,6 @@ int cil_resolve_context(struct cil_tree_node *current,
 			goto exit;
 		}
 		context->range = (struct cil_levelrange *)lvlrange_datum;
-
-		/* This could still be an anonymous levelrange even if levelrange_str is set, if levelrange_str is a param_str*/
-		if (context->range->datum.name == NULL) {
-			rc = cil_resolve_levelrange(current, context->range,
-						    db);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
-		}
 	} else if (context->range != NULL) {
 		rc = cil_resolve_levelrange(current, context->range, db);
 		if (rc != SEPOL_OK) {
@@ -3445,21 +3377,21 @@ static int cil_resolve_call_args(struct cil_tree_node *current,
 			break;
 		case CIL_LEVEL:
 			if (arg->arg_str == NULL && arg->arg != NULL) {
-				continue; // anonymous, no need to resolve
+				continue; // anonymous, resolved later
 			} else {
 				sym_index = CIL_SYM_LEVELS;
 			}
 			break;
 		case CIL_LEVELRANGE:
 			if (arg->arg_str == NULL && arg->arg != NULL) {
-				continue; // anonymous, no need to resolve
+				continue; // anonymous, resolved later
 			} else {
 				sym_index = CIL_SYM_LEVELRANGES;
 			}
 			break;
 		case CIL_CATSET:
 			if (arg->arg_str == NULL && arg->arg != NULL) {
-				continue; // anonymous, no need to resolve
+				continue; // anonymous, resolved later
 			} else {
 				sym_index = CIL_SYM_CATS;
 			}
@@ -3473,7 +3405,7 @@ static int cil_resolve_call_args(struct cil_tree_node *current,
 			break;
 		case CIL_CLASSPERMISSION:
 			if (arg->arg_str == NULL && arg->arg != NULL) {
-				continue;
+				continue; // anonymous, resolved later
 			} else {
 				sym_index = CIL_SYM_CLASSPERMSETS;
 			}
@@ -3564,6 +3496,77 @@ exit:
 	return rc;
 }
 
+/*
+ * The names in an anonymous argument are written by the caller, so they have to
+ * be resolved in the namespace of the call, like named arguments are, and not
+ * in the namespace of the macro when a rule in the macro uses the parameter.
+ * This cannot be done with the named arguments in CIL_PASS_CALL2, because the
+ * aliases and classcommons have not been resolved at that point. Instead, each
+ * kind of argument is resolved in the pass that resolves its named equivalent.
+ * A call is visited before its contents, so this is before any use.
+ */
+static int cil_resolve_call_anon_args(struct cil_tree_node *current,
+				      struct cil_db *db, enum cil_pass pass)
+{
+	struct cil_call *call = current->data;
+	struct cil_list_item *item;
+	int rc = SEPOL_OK;
+
+	if (call->args == NULL) {
+		return SEPOL_OK;
+	}
+
+	cil_list_for_each(item, call->args) {
+		struct cil_args *arg = item->data;
+
+		if (arg->arg_str != NULL || arg->arg == NULL) {
+			continue; /* named, see cil_resolve_call_args() */
+		}
+
+		switch (arg->flavor) {
+		case CIL_CATSET:
+			if (pass == CIL_PASS_MLS) {
+				rc = cil_resolve_catset(
+					current, (struct cil_catset *)arg->arg,
+					db);
+			}
+			break;
+		case CIL_LEVEL:
+			if (pass == CIL_PASS_MISC3) {
+				rc = cil_resolve_level(
+					current, (struct cil_level *)arg->arg,
+					db);
+			}
+			break;
+		case CIL_LEVELRANGE:
+			if (pass == CIL_PASS_MISC3) {
+				rc = cil_resolve_levelrange(
+					current,
+					(struct cil_levelrange *)arg->arg, db);
+			}
+			break;
+		case CIL_CLASSPERMISSION:
+			if (pass == CIL_PASS_MISC3) {
+				struct cil_classpermission *cp =
+					(struct cil_classpermission *)arg->arg;
+				rc = cil_resolve_classperms_list(
+					current, cp->classperms, db);
+			}
+			break;
+		default:
+			break;
+		}
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
+	}
+
+	return SEPOL_OK;
+
+exit:
+	return rc;
+}
+
 int cil_resolve_name_call_args(struct cil_call *call, char *name,
 			       enum cil_sym_index sym_index,
 			       struct cil_symtab_datum **datum)
@@ -4126,6 +4129,9 @@ static int __cil_resolve_ast_node(struct cil_tree_node *node,
 		break;
 	case CIL_PASS_MLS:
 		switch (node->flavor) {
+		case CIL_CALL:
+			rc = cil_resolve_call_anon_args(node, db, pass);
+			break;
 		case CIL_CATSET:
 			rc = cil_resolve_catset(
 				node, (struct cil_catset *)node->data, db);
@@ -4148,6 +4154,9 @@ static int __cil_resolve_ast_node(struct cil_tree_node *node,
 		break;
 	case CIL_PASS_MISC3:
 		switch (node->flavor) {
+		case CIL_CALL:
+			rc = cil_resolve_call_anon_args(node, db, pass);
+			break;
 		case CIL_TYPEATTRIBUTESET:
 			rc = cil_resolve_typeattributeset(node, db);
 			break;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 6ebd64625b08..f82b92d6120b 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -51,6 +51,7 @@
 #include "test-cil-macro.h"
 #include "test-cil-optional.h"
 #include "test-cil-copy.h"
+#include "test-cil-call-args.h"
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
@@ -157,6 +158,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_macro);
 	DECLARE_SUITE(cil_optional);
 	DECLARE_SUITE(cil_copy);
+	DECLARE_SUITE(cil_call_args);
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
diff --git a/libsepol/tests/test-cil-call-args.c b/libsepol/tests/test-cil-call-args.c
new file mode 100644
index 000000000000..a6c8f0ffb7bb
--- /dev/null
+++ b/libsepol/tests/test-cil-call-args.c
@@ -0,0 +1,381 @@
+#include "test-cil-call-args.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/policydb.h>
+
+#include <string.h>
+
+/*
+ * The names in an anonymous argument of a call are written by the caller. They
+ * mean what they mean in a statement at the place of the call, and what they
+ * mean in a named argument: declarations in the namespace of the macro, the
+ * parameters of the macro and the way the macro uses the parameter do not
+ * change that.
+ *
+ * Each policy gives class permissions and levels to a "direct" type or user
+ * with statements in the namespace of the call, and the same ones to an
+ * "anonymous" type or user with anonymous arguments of a call.
+ */
+
+static const char base_cil[] =
+	"(mls true)\n"
+	"(class file (read write execute))\n"
+	"(class dir (read write execute))\n"
+	"(classorder (file dir))\n"
+	"(sensitivity s0)\n"
+	"(sensitivity s1)\n"
+	"(sensitivityorder (s0 s1))\n"
+	"(category c0)\n"
+	"(category c1)\n"
+	"(categoryorder (c0 c1))\n"
+	"(sensitivitycategory s0 (c0 c1))\n"
+	"(sensitivitycategory s1 (c0 c1))\n"
+	"(role r)\n"
+	"(user u)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type kernel_t)\n"
+	"(roletype r kernel_t)\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+	"(type data_t)\n"
+	"(roletype r data_t)\n";
+
+/* lib and app declare the same names with different meanings */
+static const char namespace_cil[] =
+	"(block lib\n"
+	"  (classmap ops (use))\n"
+	"  (classmapping ops use (file (read write execute)))\n"
+	"  (categoryset cats (c1))\n"
+	"  (level low (s0))\n"
+	"  (level high (s1 (c0 c1)))\n"
+	"  (macro grant ((type T) (classpermission P))\n"
+	"    (allow T data_t P))\n"
+	"  (macro label ((user U) (level L) (levelrange R))\n"
+	"    (userlevel U L)\n"
+	"    (userrange U R))\n"
+	"  (macro clear ((user U) (categoryset C))\n"
+	"    (userlevel U (s0))\n"
+	"    (userrange U ((s0) (s1 (C)))))\n"
+	"  (type direct_t)\n"
+	"  (roletype r direct_t)\n"
+	"  (allow direct_t data_t (ops (use)))\n"
+	"  (user label_direct_u)\n"
+	"  (userrole label_direct_u r)\n"
+	"  (userlevel label_direct_u (s0 (cats)))\n"
+	"  (userrange label_direct_u (low high))\n"
+	"  (user clear_direct_u)\n"
+	"  (userrole clear_direct_u r)\n"
+	"  (userlevel clear_direct_u (s0))\n"
+	"  (userrange clear_direct_u ((s0) (s1 (cats)))))\n"
+	"(block app\n"
+	"  (classmap ops (use))\n"
+	"  (classmapping ops use (file (read)))\n"
+	"  (categoryset cats (c0))\n"
+	"  (level low (s0))\n"
+	"  (level high (s0 (c0)))\n"
+	"  (type direct_t)\n"
+	"  (roletype r direct_t)\n"
+	"  (allow direct_t data_t (ops (use)))\n"
+	"  (type named_t)\n"
+	"  (roletype r named_t)\n"
+	"  (classpermission perms)\n"
+	"  (classpermissionset perms (ops (use)))\n"
+	"  (call lib.grant (named_t perms))\n"
+	"  (type anonymous_t)\n"
+	"  (roletype r anonymous_t)\n"
+	"  (call lib.grant (anonymous_t (ops (use))))\n"
+	"  (user label_direct_u)\n"
+	"  (userrole label_direct_u r)\n"
+	"  (userlevel label_direct_u (s0 (cats)))\n"
+	"  (userrange label_direct_u (low high))\n"
+	"  (user label_named_u)\n"
+	"  (userrole label_named_u r)\n"
+	"  (level level (s0 (cats)))\n"
+	"  (levelrange range (low high))\n"
+	"  (call lib.label (label_named_u level range))\n"
+	"  (user label_anonymous_u)\n"
+	"  (userrole label_anonymous_u r)\n"
+	"  (call lib.label (label_anonymous_u (s0 (cats)) (low high)))\n"
+	"  (user clear_direct_u)\n"
+	"  (userrole clear_direct_u r)\n"
+	"  (userlevel clear_direct_u (s0))\n"
+	"  (userrange clear_direct_u ((s0) (s1 (cats))))\n"
+	"  (user clear_named_u)\n"
+	"  (userrole clear_named_u r)\n"
+	"  (call lib.clear (clear_named_u cats))\n"
+	"  (user clear_anonymous_u)\n"
+	"  (userrole clear_anonymous_u r)\n"
+	"  (call lib.clear (clear_anonymous_u (cats))))\n";
+
+/* the parameters "file" and "s0" have the names the arguments use */
+static const char parameter_cil[] =
+	"(macro grant ((type T) (class file) (classpermission P))\n"
+	"  (allow T data_t P)\n"
+	"  (allow T self (file (write))))\n"
+	"(macro label ((user U) (sensitivity s0) (level L))\n"
+	"  (userlevel U L)\n"
+	"  (userrange U (L (s0 (c0 c1)))))\n"
+	"(type direct_t)\n"
+	"(roletype r direct_t)\n"
+	"(allow direct_t data_t (file (read)))\n"
+	"(allow direct_t self (dir (write)))\n"
+	"(type anonymous_t)\n"
+	"(roletype r anonymous_t)\n"
+	"(call grant (anonymous_t dir (file (read))))\n"
+	"(user direct_u)\n"
+	"(userrole direct_u r)\n"
+	"(userlevel direct_u (s0 (c0)))\n"
+	"(userrange direct_u ((s0 (c0)) (s1 (c0 c1))))\n"
+	"(user anonymous_u)\n"
+	"(userrole anonymous_u r)\n"
+	"(call label (anonymous_u s1 (s0 (c0))))\n";
+
+/* the arguments of outer are used by the call of inner, not by a rule */
+static const char nested_cil[] =
+	"(block lib\n"
+	"  (classmap ops (use))\n"
+	"  (classmapping ops use (file (read write execute)))\n"
+	"  (categoryset cats (c1))\n"
+	"  (level low (s0))\n"
+	"  (macro inner ((type T) (user U)\n"
+	"                (classpermission P) (levelrange R))\n"
+	"    (allow T data_t P)\n"
+	"    (userlevel U (s0))\n"
+	"    (userrange U R))\n"
+	"  (macro outer ((type T) (user U)\n"
+	"                (classpermission P) (level H))\n"
+	"    (call inner (T U P (low H)))))\n"
+	"(block app\n"
+	"  (classmap ops (use))\n"
+	"  (classmapping ops use (file (read)))\n"
+	"  (categoryset cats (c0))\n"
+	"  (type direct_t)\n"
+	"  (roletype r direct_t)\n"
+	"  (allow direct_t data_t (ops (use)))\n"
+	"  (type anonymous_t)\n"
+	"  (roletype r anonymous_t)\n"
+	"  (user direct_u)\n"
+	"  (userrole direct_u r)\n"
+	"  (userlevel direct_u (s0))\n"
+	"  (userrange direct_u (lib.low (s1 (cats))))\n"
+	"  (user anonymous_u)\n"
+	"  (userrole anonymous_u r)\n"
+	"  (call lib.outer (anonymous_t anonymous_u\n"
+	"                   (ops (use)) (s1 (cats)))))\n";
+
+/*
+ * The optional is disabled and what it declares is gone, so the names that
+ * first resolve to app.ops, app.cats, app.low and app.high have to be resolved
+ * again.
+ */
+static const char optional_cil[] =
+	"(classmap ops (use))\n"
+	"(classmapping ops use (file (read)))\n"
+	"(categoryset cats (c0))\n"
+	"(level low (s0))\n"
+	"(level high (s0 (c0)))\n"
+	"(macro grant ((type T) (classpermission P))\n"
+	"  (allow T data_t P))\n"
+	"(macro label ((user U) (level L) (levelrange R))\n"
+	"  (userlevel U L)\n"
+	"  (userrange U R))\n"
+	"(macro clear ((user U) (categoryset C))\n"
+	"  (userlevel U (s0))\n"
+	"  (userrange U ((s0) (s1 (C)))))\n"
+	"(block app\n"
+	"  (optional disabled\n"
+	"    (classmap ops (use))\n"
+	"    (classmapping ops use (file (read write execute)))\n"
+	"    (categoryset cats (c1))\n"
+	"    (level low (s0))\n"
+	"    (level high (s1 (c0 c1)))\n"
+	"    (allow kernel_t missing_t (file (read))))\n"
+	"  (type direct_t)\n"
+	"  (roletype r direct_t)\n"
+	"  (allow direct_t data_t (ops (use)))\n"
+	"  (type anonymous_t)\n"
+	"  (roletype r anonymous_t)\n"
+	"  (call grant (anonymous_t (ops (use))))\n"
+	"  (user label_direct_u)\n"
+	"  (userrole label_direct_u r)\n"
+	"  (userlevel label_direct_u (s0 (cats)))\n"
+	"  (userrange label_direct_u (low high))\n"
+	"  (user label_anonymous_u)\n"
+	"  (userrole label_anonymous_u r)\n"
+	"  (call label (label_anonymous_u (s0 (cats)) (low high)))\n"
+	"  (user clear_direct_u)\n"
+	"  (userrole clear_direct_u r)\n"
+	"  (userlevel clear_direct_u (s0))\n"
+	"  (userrange clear_direct_u ((s0) (s1 (cats))))\n"
+	"  (user clear_anonymous_u)\n"
+	"  (userrole clear_anonymous_u r)\n"
+	"  (call clear (clear_anonymous_u (cats))))\n";
+
+int cil_call_args_test_init(void)
+{
+	return 0;
+}
+
+int cil_call_args_test_cleanup(void)
+{
+	return 0;
+}
+
+static sepol_policydb_t *compile(const char *name, const char *policy)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db;
+
+	cil_db_init(&db);
+	if (cil_add_file(db, "base.cil", base_cil, strlen(base_cil)) ||
+	    cil_add_file(db, name, policy, strlen(policy)) || cil_compile(db) ||
+	    cil_build_policydb(db, &pdb))
+		pdb = NULL;
+	cil_db_destroy(&db);
+
+	return pdb;
+}
+
+/* the permissions of tclass that type is allowed on data_t */
+static uint32_t perms(policydb_t *p, const char *type, const char *tclass)
+{
+	type_datum_t *source = hashtab_search(p->p_types.table, type);
+	type_datum_t *target = hashtab_search(p->p_types.table, "data_t");
+	class_datum_t *cladatum = hashtab_search(p->p_classes.table, tclass);
+	avtab_datum_t *datum;
+	avtab_key_t key;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(source);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(target);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cladatum);
+
+	key.source_type = source->s.value;
+	key.target_type = target->s.value;
+	key.target_class = cladatum->s.value;
+	key.specified = AVTAB_ALLOWED;
+	datum = avtab_search(&p->te_avtab, &key);
+
+	return datum ? datum->data : 0;
+}
+
+/* whether two users have the same default level and the same range */
+static int same_label(policydb_t *p, const char *name1, const char *name2)
+{
+	user_datum_t *user1 = hashtab_search(p->p_users.table, name1);
+	user_datum_t *user2 = hashtab_search(p->p_users.table, name2);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(user1);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(user2);
+
+	return mls_level_eq(&user1->exp_dfltlevel, &user2->exp_dfltlevel) &&
+	       mls_range_eq(&user1->exp_range, &user2->exp_range);
+}
+
+static void test_cil_call_args_namespace(void)
+{
+	sepol_policydb_t *pdb = compile("namespace.cil", namespace_cil);
+	policydb_t *p;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	/* the test shows nothing unless the names mean something else in lib */
+	CU_ASSERT(perms(p, "lib.direct_t", "file") !=
+		  perms(p, "app.direct_t", "file"));
+	CU_ASSERT(!same_label(p, "lib.label_direct_u", "app.label_direct_u"));
+	CU_ASSERT(!same_label(p, "lib.clear_direct_u", "app.clear_direct_u"));
+
+	/* classpermission */
+	CU_ASSERT(perms(p, "app.named_t", "file") ==
+		  perms(p, "app.direct_t", "file"));
+	CU_ASSERT(perms(p, "app.anonymous_t", "file") ==
+		  perms(p, "app.direct_t", "file"));
+
+	/* level and levelrange */
+	CU_ASSERT(same_label(p, "app.label_named_u", "app.label_direct_u"));
+	CU_ASSERT(same_label(p, "app.label_anonymous_u", "app.label_direct_u"));
+
+	/* categoryset */
+	CU_ASSERT(same_label(p, "app.clear_named_u", "app.clear_direct_u"));
+	CU_ASSERT(same_label(p, "app.clear_anonymous_u", "app.clear_direct_u"));
+
+	sepol_policydb_free(pdb);
+}
+
+static void test_cil_call_args_parameter(void)
+{
+	sepol_policydb_t *pdb = compile("parameter.cil", parameter_cil);
+	policydb_t *p;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	CU_ASSERT(perms(p, "direct_t", "file") != 0);
+	CU_ASSERT(perms(p, "anonymous_t", "file") ==
+		  perms(p, "direct_t", "file"));
+	CU_ASSERT(perms(p, "anonymous_t", "dir") == 0);
+	CU_ASSERT(same_label(p, "anonymous_u", "direct_u"));
+
+	sepol_policydb_free(pdb);
+}
+
+static void test_cil_call_args_nested(void)
+{
+	sepol_policydb_t *pdb = compile("nested.cil", nested_cil);
+	policydb_t *p;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	CU_ASSERT(perms(p, "app.direct_t", "file") != 0);
+	CU_ASSERT(perms(p, "app.anonymous_t", "file") ==
+		  perms(p, "app.direct_t", "file"));
+	CU_ASSERT(same_label(p, "app.anonymous_u", "app.direct_u"));
+
+	sepol_policydb_free(pdb);
+}
+
+static void test_cil_call_args_optional(void)
+{
+	sepol_policydb_t *pdb = compile("optional.cil", optional_cil);
+	policydb_t *p;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	CU_ASSERT(perms(p, "app.direct_t", "file") != 0);
+	CU_ASSERT(perms(p, "app.anonymous_t", "file") ==
+		  perms(p, "app.direct_t", "file"));
+	CU_ASSERT(same_label(p, "app.label_anonymous_u", "app.label_direct_u"));
+	CU_ASSERT(same_label(p, "app.clear_anonymous_u", "app.clear_direct_u"));
+
+	sepol_policydb_free(pdb);
+}
+
+int cil_call_args_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_call_args_namespace",
+				test_cil_call_args_namespace)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_args_parameter",
+				test_cil_call_args_parameter)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_args_nested",
+				test_cil_call_args_nested)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_args_optional",
+				test_cil_call_args_optional)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-call-args.h b/libsepol/tests/test-cil-call-args.h
new file mode 100644
index 000000000000..c7c3e693b9b5
--- /dev/null
+++ b/libsepol/tests/test-cil-call-args.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CALL_ARGS_H__
+#define TEST_CIL_CALL_ARGS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_call_args_test_init(void);
+int cil_call_args_test_cleanup(void);
+int cil_call_args_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

