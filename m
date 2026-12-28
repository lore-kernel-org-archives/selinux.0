Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492133;
	b=QKE4GuttATk5KAR2DVISrVgAsUJllMcf4Kwg9EmJIz9r/ZpBjArUeYyKfgNobis+kBnP
	 GzyjfFuBPFFg9E30TR+/uSn9HQJjuGkxl/f9VFJJgmRtXgkorIZOpvHxAW4L/NESPJ6UG
	 OJwyAZTTkjGGrAvq/syCLx06Cay06fseG5sYLwBr+rO4jezCw5Q4y2nSdLudLpUxaBY6F
	 QA78KYV4NJtfWnyn8LvvZJpp9a5hUYWUIIm6sDgHfMdud5EnO83z2jetgssqrFC0hiiIY
	 FobbKkVLGx+elPdNRfFGP85mXau4eGo6rSJJ6FDfY7rKFrkKaiq7GLieHtK7gSqGx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lfoDzIo7serB1sQmlcjb4iOYNUH7jOdWST9xD0cWZiE=;
	b=O8c9oqfb4eSA7S78SpReRgxltFfhRzFr57RvL8LAu5IOpsFVs1sy/PkVM8hM5nT7IPnx
	 XD4IzZz/kgfWYgbIMTvK93BZaBPXRVEW41fTF4pCSrFzk/ZGOX02AyJoTB+RcGvQdlFbI
	 BptacpRHETukDVLByYuDVMSerM4irwQeQEKM3bmtVZ8rLmQvT9/mjZnrzW8lxrHbqbRAC
	 VV3RwAWH8FO8Dh1KLMovyPAm0ro4ibH4M5N/0fPrPMMjrGT3lEJrAbW9gePUiybXxlGhg
	 w+Rs2wKOpibbrwlf2W2h5RjOPvrDYqZaJKP8i0wNPg/+lp7q7nnnJ+4dq6Oj2/ZuwWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGJZLP6t;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731A9606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731A9606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HGJZLP6t
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95284f2cf2aso575172185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492131; x=1799096931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfoDzIo7serB1sQmlcjb4iOYNUH7jOdWST9xD0cWZiE=;
        b=HGJZLP6tiNAy2FIjYjWGYLwsE8d9eg9uSZk9fF6llMQU/k6NJMr2VAIq2NwIQyKhcG
         Xu+6iHQL+W/+ErXnsbEHiHjcuCiIpb2v4gAURQ1QSZpSVrBhnH4lI+JmWeD+6qpG7Ks+
         zH821ANm81Ihb4bsCtjEg5Lx/rUpvxx9wJO/M9/HaKgm+qCCcp2KLwyVeNsD9gAOrOTZ
         tAgJSd+EMVPp7+zqoGJPFbirw6A0I+j5PapHXyJuhmPjKEkJXWXdr8CUCxOdovR6oSEx
         9+Wdc/PRqdYNNnJtLnEAQJg9bKdpi1q8SfCGfdoTUosuh1EoIWErfFAgAf5m25tBDAoO
         +D9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492131; x=1799096931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfoDzIo7serB1sQmlcjb4iOYNUH7jOdWST9xD0cWZiE=;
        b=o8ZWY9wFF3zCSUE426OFJVedvqqt45h8+D3K/n1C1pr1CQ7yN0zz2frJC2LkS/Ft4m
         RvE7IhP7QhqJ8ZDNKrm+urkd0QpIFT+M+Aw57hXucvRN6QKarkj/RBIYOLXSsuW31gpz
         rKtJpIJMTWu622Yq8epAXCnlTWUHCimJoYYOn2sdZN/rkn6O7emMgGvGFAWGNsk6cKYJ
         9rPd7A35Tz+V7Lyl+lRkHJVY7fDk7ZthEY0jtx06NIY964Yt64ZPk+UYerfw9M/ix4e4
         cXzOctTsPoIeONc6x6Q/zp9pkH8j8IE7uKXG6Umd+XENet3/sOt4F+N1z/XbahTVA74Z
         iN9Q==
X-Gm-Message-State: AB4q+uG42pzOmVdcSmA1JWquK9nf369HbZxSF8im6bsFQ0dPU7aPw/PH
	qLGx/B/N58CgjcBxo0rAInfS4n3ENuqToWQu2xub6WtWUmgyPO2bP2xwavMxthN/
X-Gm-Gg: AZFdTZfg3GYBb7L2idTfjU4LMU1FajCx9MWirHrRTfwEEJ3f+tx+/mGnW4FHISqFuyq
	+sYkmK4OSnSlrFAvWr1lA+Y/XWlrKJ2P/d2BFiRZk7BBC10M2vl2GuivhFTBdNaEXmNIqr1022c
	FThBut4NhpDWjtBIQah34pIM4iwY7KgKbmGyOu57nkLL3a0usHcvg4RZoOkrXFGwKANbk+o43L0
	DqsQDzrfNNfw7MEhxU4F5ym3Oc/lEFegIOXo7AzcgBo8oyRruFPsdF9nlbt17J2+CzwmciIiSRz
	lh2R6O7QKmNh3T/AD19Hxr+DwOPtSdhJLqjBjQUgYn/mbSe5CA/PzMjKCqeDzm0XCyNkepcsxZy
	Q8k3FnIQ7esZNJDN4Yq0Kauwp8n308fxwVBuIIzxF4LYqho2yfgilhwttBMmk2kgevJGxRF8A4X
	6t5enwk+J0EkGQVM5OFMNO6ciwuQaDL67RydlysEi9SjtMgxmd9pipDevg2DxjbV7RfGjw3oUsi
	20t1GoDwn9DKIqAuuNW3FAHgK1ULY7/NheHQdU1iq3IVZnSVEKl9YVE1X0e4Zx0/QOY2EDh9Br3
	cjPu3HZl0TuRhC+G49zlnD9GHfyZ2uaUCJVaKacN1k30M7+mflEdmk0LgK58rrH/gzBmURldfct
	eJIEbA7flZ0Je89jIe3k9aZkxudM8yjPq3bojhJR+hmEfjMs+fmXikxT1mSeATTlMqRC4Rdmnei
	fgHIFhC0xv2HBterTc+rxlWOP42xZ5GsQPWNTBu3Iw/Sk0clkCRjBUdT6HkgtBnINPdXcd
X-Received: by 2002:a05:620a:44c8:b0:94f:2cf:74f1 with SMTP id af79cd13be357-9562bf0c712mr3861539485a.25.1798492131445;
        Mon, 28 Dec 2026 13:08:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 170/423] libsepol: warn of names that checkpolicy reads as bounds in a policy.conf
Date: Mon, 28 Dec 2026 16:02:01 -0500
Message-ID: <20261228210648.3758819-170-stephen.smalley.work@gmail.com>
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

A dot in the name of a type, a role or a user means nothing in CIL,
where everything in a block has one, and nothing in a kernel policy.
checkpolicy reads it as bounds: app.helper is bounded by app.  So the
policy.conf that secil2conf, or checkpolicy -b -F, writes for

    (type app)
    (block app (type helper))

is built into a policy in which app.helper may do no more than app,
without a message from either program, and without a type app
checkpolicy refuses the file.  checkpolicy bounds a type when it reads
the declaration.  It bounds a role or a user in the hierarchy check,
which -N turns off.

policy.conf has no way to say that such a type is not bounded, so the
file is written as before, and each name that checkpolicy reads
otherwise than the policy has it is logged as a warning, with what
checkpolicy does with it:

    checkpolicy takes the type app.helper in a policy.conf as bounded
    by app, which it is not in this policy

A name whose bounds in the policy are those that the dot stands for
gets no warning.

secil2conf showed errors only and now shows warnings too without -v,
or this one would not be seen.  checkpolicy shows the messages of the
library as it is.

Not changed: a boolean with a dot in its name is written as before;
checkpolicy refuses it.

Reference: ANT-2026-7DCC3UAW
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Fixes: 0a08fd1e6979 ("libsepol: Add ability to convert binary policy to policy.conf file")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c                 | 125 +++++++++-
 libsepol/src/kernel_to_conf.c                 | 109 +++++++++
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/test-policy-conf-dotted-names.c     | 225 ++++++++++++++++++
 .../tests/test-policy-conf-dotted-names.h     |  10 +
 secilc/secil2conf.8.xml                       |   2 +-
 secilc/secil2conf.c                           |   3 +-
 7 files changed, 473 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/test-policy-conf-dotted-names.c
 create mode 100644 libsepol/tests/test-policy-conf-dotted-names.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 6dd74f61e866..6c9a353bb583 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -35,6 +35,8 @@
 #include <inttypes.h>
 
 #include <sepol/policydb/conditional.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/symtab.h>
 #include <sepol/errcodes.h>
 
 #include "cil_internal.h"
@@ -2252,12 +2254,120 @@ static int cil_check_user_bounds(struct cil_db *db)
 	return rc;
 }
 
+/*
+ * CIL attaches no meaning to a dot in a name, which every type, role and user
+ * in a block has, but checkpolicy reads the type, role or user a.b as bounded
+ * by a.  It bounds a type when it reads its declaration, and a role or a user
+ * in the hierarchy check, which -N turns off.  The policy that it builds from
+ * the policy.conf then differs from this one, or it refuses the policy.conf,
+ * and nothing that could be written to the policy.conf changes that.  Say so
+ * for each such name.
+ */
+static int cil_warn_dotted_names(struct cil_list *decls,
+				 struct cil_list *aliases,
+				 enum cil_flavor flavor)
+{
+	const char *kind = flavor == CIL_TYPE ? "type" :
+			   flavor == CIL_ROLE ? "role" :
+						"user";
+	/* a role or a user is bounded in the hierarchy check */
+	const char *unless = flavor == CIL_TYPE ? "" :
+						  ", unless it is run with -N,";
+	struct cil_list_item *item;
+	struct cil_symtab_datum *datum;
+	struct cil_alias *alias;
+	void *bounds, *implied;
+	char *parent, *dot;
+	symtab_t names;
+	int rc = SEPOL_OK;
+
+	if (symtab_init(&names, 1 << 10) != 0) {
+		cil_log(CIL_ERR, "Out of memory\n");
+		return SEPOL_ERR;
+	}
+
+	/*
+	 * What the policy.conf declares, by name.  An alias stands for its
+	 * type, and an attribute bounds nothing.
+	 */
+	cil_list_for_each(item, decls) {
+		datum = item->data;
+		if (hashtab_insert(names.table, datum->fqn, datum) ==
+		    SEPOL_ENOMEM) {
+			cil_log(CIL_ERR, "Out of memory\n");
+			rc = SEPOL_ERR;
+			goto exit;
+		}
+	}
+	if (aliases != NULL) {
+		cil_list_for_each(item, aliases) {
+			alias = item->data;
+			if (alias->actual == NULL) {
+				continue;
+			}
+			if (hashtab_insert(names.table, alias->datum.fqn,
+					   alias->actual) == SEPOL_ENOMEM) {
+				cil_log(CIL_ERR, "Out of memory\n");
+				rc = SEPOL_ERR;
+				goto exit;
+			}
+		}
+	}
+
+	cil_list_for_each(item, decls) {
+		datum = item->data;
+		dot = strrchr(datum->fqn, '.');
+		if (dot == NULL) {
+			continue;
+		}
+
+		switch (flavor) {
+		case CIL_TYPE:
+			bounds = ((struct cil_type *)datum)->bounds;
+			break;
+		case CIL_ROLE:
+			bounds = ((struct cil_role *)datum)->bounds;
+			break;
+		default:
+			bounds = ((struct cil_user *)datum)->bounds;
+			break;
+		}
+
+		parent = cil_strdup(datum->fqn);
+		parent[dot - datum->fqn] = '\0';
+		implied = hashtab_search(names.table, parent);
+
+		if (implied == NULL) {
+			cil_log(CIL_WARN,
+				"checkpolicy%s refuses the %s %s in a policy.conf: it reads the name as bounds by a %s %s, and there is none\n",
+				unless, kind, datum->fqn, kind, parent);
+		} else if (implied != bounds && flavor == CIL_TYPE &&
+			   bounds != NULL) {
+			cil_log(CIL_WARN,
+				"checkpolicy refuses the type %s in a policy.conf: it reads the name as bounds by %s, and the type is bounded by %s\n",
+				datum->fqn, parent, DATUM(bounds)->fqn);
+		} else if (implied != bounds) {
+			cil_log(CIL_WARN,
+				"checkpolicy%s takes the %s %s in a policy.conf as bounded by %s, which it is not in this policy\n",
+				unless, kind, datum->fqn, parent);
+		}
+
+		free(parent);
+	}
+
+exit:
+	symtab_destroy(&names);
+
+	return rc;
+}
+
 int cil_gen_policy(FILE *out, struct cil_db *db)
 {
 	unsigned i;
 	struct cil_tree_node *head = db->ast->root;
 	struct cil_list *lists[CIL_LIST_NUM_LISTS];
 	int rc_role, rc_user;
+	int rc = SEPOL_ERR;
 
 	if (db->disable_neverallow != CIL_TRUE) {
 		rc_role = cil_check_role_bounds(db);
@@ -2273,6 +2383,16 @@ int cil_gen_policy(FILE *out, struct cil_db *db)
 
 	cil_gather_statements(head, lists);
 
+	if (cil_warn_dotted_names(lists[CIL_LIST_TYPE],
+				  lists[CIL_LIST_TYPEALIAS],
+				  CIL_TYPE) != SEPOL_OK ||
+	    cil_warn_dotted_names(lists[CIL_LIST_ROLE], NULL, CIL_ROLE) !=
+		    SEPOL_OK ||
+	    cil_warn_dotted_names(lists[CIL_LIST_USER], NULL, CIL_USER) !=
+		    SEPOL_OK) {
+		goto exit;
+	}
+
 	cil_class_decls_to_policy(out, db->classorder);
 
 	cil_sid_decls_to_policy(out, db->sidorder);
@@ -2350,9 +2470,12 @@ int cil_gen_policy(FILE *out, struct cil_db *db)
 	cil_pcidevicecons_to_policy(out, db->pcidevicecon, db->mls);
 	cil_devicetreecons_to_policy(out, db->devicetreecon, db->mls);
 
+	rc = SEPOL_OK;
+
+exit:
 	for (i = 0; i < CIL_LIST_NUM_LISTS; i++) {
 		cil_list_destroy(&lists[i], CIL_FALSE);
 	}
 
-	return SEPOL_OK;
+	return rc;
 }
diff --git a/libsepol/src/kernel_to_conf.c b/libsepol/src/kernel_to_conf.c
index 83c1363ab6eb..fa3b19dda031 100644
--- a/libsepol/src/kernel_to_conf.c
+++ b/libsepol/src/kernel_to_conf.c
@@ -3377,6 +3377,110 @@ exit:
 	return rc;
 }
 
+static int warn_dotted_name(struct policydb *pdb, unsigned sym,
+			    const char *name, uint32_t bounds)
+{
+	const char *kind = sym == SYM_TYPES ? "type" :
+			   sym == SYM_ROLES ? "role" :
+					      "user";
+	/* a role or a user is bounded in the hierarchy check */
+	const char *unless = sym == SYM_TYPES ? "" :
+						", unless it is run with -N,";
+	const char *dot;
+	char *parent_name;
+	void *parent;
+	uint32_t implied = 0;
+
+	dot = name ? strrchr(name, '.') : NULL;
+	if (!dot) {
+		return 0;
+	}
+
+	parent_name = strndup(name, dot - name);
+	if (!parent_name) {
+		ERR(NULL, "Out of memory");
+		return -1;
+	}
+
+	/* an alias stands for its type, and an attribute bounds nothing */
+	parent = hashtab_search(pdb->symtab[sym].table, parent_name);
+	if (parent && sym == SYM_TYPES) {
+		if (((type_datum_t *)parent)->flavor != TYPE_ATTRIB) {
+			implied = ((type_datum_t *)parent)->s.value;
+		}
+	} else if (parent && sym == SYM_ROLES) {
+		if (((role_datum_t *)parent)->flavor != ROLE_ATTRIB) {
+			implied = ((role_datum_t *)parent)->s.value;
+		}
+	} else if (parent) {
+		implied = ((user_datum_t *)parent)->s.value;
+	}
+
+	if (!implied) {
+		WARN(NULL,
+		     "checkpolicy%s refuses the %s %s in a policy.conf: it reads the name as bounds by a %s %s, and there is none",
+		     unless, kind, name, kind, parent_name);
+	} else if (implied != bounds && sym == SYM_TYPES && bounds) {
+		WARN(NULL,
+		     "checkpolicy refuses the type %s in a policy.conf: it reads the name as bounds by %s, and the type is bounded by %s",
+		     name, parent_name, pdb->p_type_val_to_name[bounds - 1]);
+	} else if (implied != bounds) {
+		WARN(NULL,
+		     "checkpolicy%s takes the %s %s in a policy.conf as bounded by %s, which it is not in this policy",
+		     unless, kind, name, parent_name);
+	}
+
+	free(parent_name);
+
+	return 0;
+}
+
+/*
+ * A kernel policy attaches no meaning to a dot in a name, but checkpolicy
+ * reads the type, role or user a.b as bounded by a.  It bounds a type when it
+ * reads its declaration, and a role or a user in the hierarchy check, which
+ * -N turns off.  The policy that it builds from the policy.conf then differs
+ * from this one, or it refuses the policy.conf, and nothing that could be
+ * written to the policy.conf changes that.  Say so for each such name.
+ */
+static int warn_dotted_names(struct policydb *pdb)
+{
+	unsigned i;
+	int rc = 0;
+
+	for (i = 0; rc == 0 && i < pdb->p_types.nprim; i++) {
+		type_datum_t *type = pdb->type_val_to_struct[i];
+
+		if (type && type->flavor == TYPE_TYPE) {
+			rc = warn_dotted_name(pdb, SYM_TYPES,
+					      pdb->p_type_val_to_name[i],
+					      type->bounds);
+		}
+	}
+
+	for (i = 0; rc == 0 && i < pdb->p_roles.nprim; i++) {
+		role_datum_t *role = pdb->role_val_to_struct[i];
+
+		if (role && role->flavor == ROLE_ROLE) {
+			rc = warn_dotted_name(pdb, SYM_ROLES,
+					      pdb->p_role_val_to_name[i],
+					      role->bounds);
+		}
+	}
+
+	for (i = 0; rc == 0 && i < pdb->p_users.nprim; i++) {
+		user_datum_t *user = pdb->user_val_to_struct[i];
+
+		if (user) {
+			rc = warn_dotted_name(pdb, SYM_USERS,
+					      pdb->p_user_val_to_name[i],
+					      user->bounds);
+		}
+	}
+
+	return rc;
+}
+
 int sepol_kernel_policydb_to_conf(FILE *out, struct policydb *pdb)
 {
 	struct strs *mls_constraints = NULL;
@@ -3390,6 +3494,11 @@ int sepol_kernel_policydb_to_conf(FILE *out, struct policydb *pdb)
 		return rc;
 	}
 
+	rc = warn_dotted_names(pdb);
+	if (rc != 0) {
+		return rc;
+	}
+
 	rc = strs_init(&mls_constraints, 32);
 	if (rc != 0) {
 		goto exit;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 85adcb8eab35..34708c1e3e45 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -56,6 +56,7 @@
 #include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
 #include "test-cil-policy-bounds.h"
+#include "test-policy-conf-dotted-names.h"
 #include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
@@ -145,6 +146,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
 	DECLARE_SUITE(cil_policy_bounds);
+	DECLARE_SUITE(policy_conf_dotted_names);
 	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
diff --git a/libsepol/tests/test-policy-conf-dotted-names.c b/libsepol/tests/test-policy-conf-dotted-names.c
new file mode 100644
index 000000000000..9c4969eff02b
--- /dev/null
+++ b/libsepol/tests/test-policy-conf-dotted-names.c
@@ -0,0 +1,225 @@
+#include "test-policy-conf-dotted-names.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/debug.h>
+#include <sepol/errcodes.h>
+#include <sepol/kernel_to_conf.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+/* the handle of the messages that are logged without one */
+extern struct sepol_handle sepol_compat_handle;
+extern void sepol_msg_default_handler(void *varg, sepol_handle_t *handle,
+				      const char *fmt, ...);
+
+static const char base_policy[] =
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(type sys_t)\n"
+	"(allow sys_t self (file (read write)))\n"
+	"(role object_r)\n"
+	"(role sys_r)\n"
+	"(roletype sys_r sys_t)\n"
+	"(user sys_u)\n"
+	"(userrole sys_u sys_r)\n"
+	"(userlevel sys_u (s0))\n"
+	"(userrange sys_u ((s0) (s0)))\n"
+	"(sidcontext kernel (sys_u sys_r sys_t ((s0) (s0))))\n";
+
+#define USER(name)                                                   \
+	"(user " name ") (userlevel " name " (s0)) (userrange " name \
+	" ((s0) (s0)))"
+#define WITH_N "checkpolicy, unless it is run with -N,"
+#define NO_PARENT(kind, parent)                                                \
+	" in a policy.conf: it reads the name as bounds by a " kind " " parent \
+	", and there is none\n"
+#define BOUNDED(parent)                           \
+	" in a policy.conf as bounded by " parent \
+	", which it is not in this policy\n"
+
+/*
+ * A type, role or user in a CIL block has a dot in its name, which checkpolicy
+ * reads as bounds. Each case is a policy and what is said about it when it is
+ * written as a policy.conf, if anything.
+ */
+static const struct {
+	const char *cil;
+	const char *warning;
+} cases[] = {
+	{ "(type plain)", NULL },
+	/* types: bounded when the declaration is read */
+	{ "(type app) (block app (type helper))",
+	  "checkpolicy takes the type app.helper" BOUNDED("app") },
+	{ "(type real) (typealias app) (typealiasactual app real)"
+	  "(block app (type helper))",
+	  "checkpolicy takes the type app.helper" BOUNDED("app") },
+	{ "(block app (type helper))",
+	  "checkpolicy refuses the type app.helper" NO_PARENT("type", "app") },
+	{ "(typeattribute app) (typeattributeset app (sys_t))"
+	  "(allow app self (file (read))) (block app (type helper))",
+	  "checkpolicy refuses the type app.helper" NO_PARENT("type", "app") },
+	{ "(type app) (type elsewhere) (block app (type helper))"
+	  "(typebounds elsewhere app.helper)",
+	  "checkpolicy refuses the type app.helper in a policy.conf: "
+	  "it reads the name as bounds by app, "
+	  "and the type is bounded by elsewhere\n" },
+	/* the bounds that the name stands for */
+	{ "(type app) (block app (type helper)) (typebounds app app.helper)",
+	  NULL },
+	/* roles and users: bounded in the hierarchy check */
+	{ "(role a) (block a (role b))",
+	  WITH_N " takes the role a.b" BOUNDED("a") },
+	{ "(block a (role b))",
+	  WITH_N " refuses the role a.b" NO_PARENT("role", "a") },
+	{ USER("a") "(block a " USER("b") ")",
+	  WITH_N " takes the user a.b" BOUNDED("a") },
+	{ "(block a " USER("b") ")",
+	  WITH_N " refuses the user a.b" NO_PARENT("user", "a") },
+};
+
+static char messages[2048];
+
+static void cil_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	strncat(messages, msg, sizeof(messages) - strlen(messages) - 1);
+}
+
+static void stderr_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	fprintf(stderr, "%s", msg);
+}
+
+__attribute__((format(printf, 3, 4))) static void
+sepol_msg_handler(__attribute__((unused)) void *varg,
+		  __attribute__((unused)) sepol_handle_t *handle,
+		  const char *fmt, ...)
+{
+	size_t len = strlen(messages);
+	va_list ap;
+
+	va_start(ap, fmt);
+	vsnprintf(messages + len, sizeof(messages) - len, fmt, ap);
+	va_end(ap);
+	strncat(messages, "\n", sizeof(messages) - strlen(messages) - 1);
+}
+
+int policy_conf_dotted_names_test_init(void)
+{
+	cil_set_log_handler(cil_log_handler);
+	cil_set_log_level(CIL_WARN);
+	sepol_msg_set_callback(&sepol_compat_handle, sepol_msg_handler, NULL);
+	return 0;
+}
+
+/* What the suites after this one get, as before this one */
+int policy_conf_dotted_names_test_cleanup(void)
+{
+	cil_set_log_handler(stderr_log_handler);
+	cil_set_log_level(CIL_ERR);
+	sepol_msg_set_callback(&sepol_compat_handle, sepol_msg_default_handler,
+			       NULL);
+	return 0;
+}
+
+static void check_messages(const char *warning)
+{
+	if (warning != NULL) {
+		CU_ASSERT_PTR_NOT_NULL(strstr(messages, warning));
+	} else {
+		CU_ASSERT_PTR_NULL(strstr(messages, "checkpolicy"));
+	}
+}
+
+static cil_db_t *compile(const char *cil)
+{
+	cil_db_t *db;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_EQUAL_FATAL(cil_add_file(db, "base.cil", base_policy,
+					   strlen(base_policy)),
+			      SEPOL_OK);
+	CU_ASSERT_EQUAL_FATAL(cil_add_file(db, "case.cil", cil, strlen(cil)),
+			      SEPOL_OK);
+	CU_ASSERT_EQUAL_FATAL(cil_compile(db), SEPOL_OK);
+
+	return db;
+}
+
+/* The policy.conf that is written from CIL, as by secil2conf */
+static void test_policy_conf_dotted_names_cil(void)
+{
+	unsigned i;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		cil_db_t *db = compile(cases[i].cil);
+		char *conf = NULL;
+		size_t len = 0;
+		FILE *out = open_memstream(&conf, &len);
+
+		CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+		messages[0] = '\0';
+		cil_write_policy_conf(out, db);
+		CU_ASSERT_EQUAL_FATAL(fclose(out), 0);
+		/* it is written all the same */
+		CU_ASSERT_PTR_NOT_NULL(strstr(conf, "\nuser sys_u roles"));
+		check_messages(cases[i].warning);
+
+		free(conf);
+		cil_db_destroy(&db);
+	}
+}
+
+/* The policy.conf that is written from a kernel policy, as by checkpolicy -F */
+static void test_policy_conf_dotted_names_kernel(void)
+{
+	unsigned i;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		cil_db_t *db = compile(cases[i].cil);
+		sepol_policydb_t *pdb = NULL;
+		char *conf = NULL;
+		size_t len = 0;
+		FILE *out;
+
+		CU_ASSERT_EQUAL_FATAL(cil_build_policydb(db, &pdb), SEPOL_OK);
+		out = open_memstream(&conf, &len);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+		messages[0] = '\0';
+		CU_ASSERT_EQUAL(sepol_kernel_policydb_to_conf(out, &pdb->p), 0);
+		CU_ASSERT_EQUAL_FATAL(fclose(out), 0);
+		/* it is written all the same */
+		CU_ASSERT_PTR_NOT_NULL(strstr(conf, "\nuser sys_u roles"));
+		check_messages(cases[i].warning);
+
+		free(conf);
+		sepol_policydb_free(pdb);
+		cil_db_destroy(&db);
+	}
+}
+
+int policy_conf_dotted_names_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "policy_conf_dotted_names_cil",
+				test_policy_conf_dotted_names_cil)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "policy_conf_dotted_names_kernel",
+				test_policy_conf_dotted_names_kernel)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-policy-conf-dotted-names.h b/libsepol/tests/test-policy-conf-dotted-names.h
new file mode 100644
index 000000000000..bd7aa02d3a7d
--- /dev/null
+++ b/libsepol/tests/test-policy-conf-dotted-names.h
@@ -0,0 +1,10 @@
+#ifndef TEST_POLICY_CONF_DOTTED_NAMES_H__
+#define TEST_POLICY_CONF_DOTTED_NAMES_H__
+
+#include <CUnit/Basic.h>
+
+int policy_conf_dotted_names_test_init(void);
+int policy_conf_dotted_names_test_cleanup(void);
+int policy_conf_dotted_names_add_tests(CU_pSuite suite);
+
+#endif
diff --git a/secilc/secil2conf.8.xml b/secilc/secil2conf.8.xml
index 330b6a07b42a..e70c125a370c 100644
--- a/secilc/secil2conf.8.xml
+++ b/secilc/secil2conf.8.xml
@@ -57,7 +57,7 @@
 
          <varlistentry>
             <term><option>-v, --verbose</option></term>
-            <listitem><para>Increment verbosity level.</para></listitem>
+            <listitem><para>Increment verbosity level. Errors and warnings are shown without this option.</para></listitem>
          </varlistentry>
 
          <varlistentry>
diff --git a/secilc/secil2conf.c b/secilc/secil2conf.c
index 8155a4e50861..06d41ba20468 100644
--- a/secilc/secil2conf.c
+++ b/secilc/secil2conf.c
@@ -74,7 +74,8 @@ int main(int argc, char *argv[])
 	int qualified_names = 0;
 	int opt_char;
 	int opt_index = 0;
-	enum cil_log_level log_level = CIL_ERR;
+	/* a warning can be about a policy.conf that checkpolicy reads otherwise */
+	enum cil_log_level log_level = CIL_WARN;
 	static struct option long_opts[] = {
 		{ "help", no_argument, NULL, 'h' },
 		{ "verbose", no_argument, NULL, 'v' },
-- 
2.56.1

