Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737185;
	b=o9mxfwNOoMXn3FWMzbrH8db/XGgYUG5URVRMUyb1b124PGX1rr8CmqRPJ88ec5bKssMd
	 79g3LmciZt36efgEewIgehhcQ3uivtf2Z/N6s8UAtygJaFTKzIfu4QeIooI/LiEtpFrQ6
	 9+su2G67JVVlPMII/12sInSFRCKWR4BESdFGx+9EJ8l1qg3fA62oBgDdRAYYDyEh4qDNn
	 H90XUKpBUmomaddp7miVv18SrP2L4j5t9dbZB0i+VyKK7BYv9itg8TYHY7ViMmrMFwaJU
	 IkUyv6oaSqBumg7HKB1iwRSc44E4mascN3cedpKfoJVcixyl6DiuoC1riuxjZHA6uow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9kh2WUwA/ph9Vn0ZKLhAlsKxkHjoyvAZt9zCtUYAiQ=;
	b=d8s6SONEMVPaZufBBb5NwX0YCHQlAvzWo7bkcENPug1gK4v9nLPbJDnU00OK65TcK44Z
	 dcnwhhXH1Nrk/AFety1o/KU+Kn4BvB7T6VkUwnohH/1E/vee8l92QW5uN9oVrI1ZkJyA6
	 XRX6/hOjwA9zF/gYfy5kjhBaxhrTPG/woqqvBktt5fcBSHPcA5Tjv5Xy1PRZboQfwLe8J
	 ZIM5gNx1GdI/5v92mkPcNC662MOPnXm+07W8icSZX0BZgOet1IVdWf93v+9rYiqIHLXfe
	 wFwcI42aZU0sb131SrvtVyj+XmUWTCtu2Uf3n4AFvBkLqR621AhdG1fjTR82s/ekB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfQu3Q6M;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13099606A32F
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13099606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfQu3Q6M
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-9497a167a6aso100360385a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737184; x=1797341984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9kh2WUwA/ph9Vn0ZKLhAlsKxkHjoyvAZt9zCtUYAiQ=;
        b=jfQu3Q6MBN6DdQG5BOSOhGJqc9ug98kH+motY2x90xSKdq6tzhe94wrSS8qz9JG/9D
         UA2twVtFOPk9Z0YdbiJUC1PycW6dI0yRkVAmwy2QQ96AnQzE7OeV3LujQoD7CEuUskcp
         A0DRfJ0ScjcV79Uo8ZZiR+BhYk0wubzP3qGnfmWAVgxrQElq7j5xNWl5R7BiUYmY4iKi
         uVxoMtEVfLCMfY37wDTpvM2PmwzXm9mdwMYlbdNqKKh16BlTU/ipEs5ryKog41MXmDjH
         82CkOA+LidjZoU9kjUej7xtgEVcbXTCXA6qnkUj9sB+5aLeLB7a1543mBbtfzo6/1HXr
         o33w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737184; x=1797341984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9kh2WUwA/ph9Vn0ZKLhAlsKxkHjoyvAZt9zCtUYAiQ=;
        b=aS+DgJyzjLu23D90eSjHEW0drrpb4vG234HgOAyZOGXy4vhgdDf0TMUHe+BO3anDmj
         vnEHUQNZ7BT1fo8vr89k8ZmW1PTRIEz4FwGbyekbB4uLCV78n8oVjjXYVMsYi1bYjo1i
         lNgWdcV9Y4Cb8IeiVexy6EhoMivQxb60D5GvDaUXEy7mPGR5qJNsTqip9EtSZy713txZ
         ESOOjqnBPxi2YaeWSFOzbCn7ys9M7BwrzZUZagSEmGRMGPDxLXwVM1dv6/6y6gam7XJb
         RHkyZKYUqGcdCy8W7qZ05n1fNx42o5yXOPB4r0gF7vUzLwnNL/cJxHyONg+oV22yRFne
         KVvA==
X-Gm-Message-State: APuU4Z+UuvNWu0m/EIGmr8NQfIhcHG8VUqQ2JqLLe3Y5BH/cVPDIXq+E
	OQpVdhFX8o3h4ITnTCapdNKBt/GS7OHbQsjVSiEtHwRZXGcfA7wY05yfmgOrBR5E
X-Gm-Gg: AZFdTZfp0b2XVEahiZ+9+A9LBiWlWeJz/OF6GL8d95f+cIC042+IYm77YA9yywQTUIc
	9n7pZt6uqavs7vTg+jzuWYKU3UfN8MQb12W8UaQnUHHhXeMWv4tgWNC8I2gboj79hxTxxKLXe0d
	JBkmlUHLPKxeIqmrmzY6WvM6HpTAY74NN/foM9+NRtMnkl9mgklPftiCILHa1jWTRh/v38HLVAY
	f0OBpPksyYw+stBAS+sUWJuJ3PzIKkjdCdoDS47ckAlLXPtkBOpiRiwFBIV4c4nONZNgUcZ8bAu
	Kgs2vyG3okZj8DDfbkdH6vIEjG2wP0UpOdvwNvl6C1CpxOgSZ2hyAmCu53vyb1blXDErWDt+PD7
	PKIYhKeUW5nBqBywRiyGI+csGfOGIzGvS7d0wo0koCSlNGWWkYSjlZ1QzNYev7EGvxpD1Jb7y5c
	nq4qjfsheMmyPj/cStl4SqDWqQQS0wTXh/s4kgnwzCSlNWu9V18vedGwYBDUAJAWLx40YODyNlw
	SeIYP/372dBGGqF98TXqvJJ0MEwGkavmaG2/W9YRhc0Dzk3NGR7sMW9bKi7VD1xJHa0V4ZjhUFl
	K/qoidxv7POOb+CKNsfR8kQGt4Uxblu7iPL8ewvSucV4AbXcfMj93uepUiWDgpXUi1Y5nGKJ1X3
	HsAiqLwTuLaREISl1f8Os+k0UNHYCufnBpbrg+nQleL7Nhyjj2iztRahruP/+BbSLZmPoN5dITB
	F8PESlc1goEZ+bkl9NtJsydpxrpNEMEcHEj3epn1AQZfICcg==
X-Received: by 2002:a05:620a:a29b:20b0:949:8ee5:6faa with SMTP id af79cd13be357-94ab4425d6emr288412785a.4.1796737184041;
        Tue, 08 Dec 2026 05:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 6/7] libsepol: keep a promoted scope declaration last
Date: Tue,  8 Dec 2026 08:39:26 -0500
Message-ID: <20261208133927.5978-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

A scope list can contain both requiring and declaring block IDs.
When a requirement becomes a declaration, an existing entry for that
block need not be last. Readers that use the last ID to find the
declaring block can then consult the wrong block.

Move the existing ID to the end on promotion, preserving the order of
the other entries. Leave duplicate requirements alone. Affected binary
modules must be recompiled to regenerate their scope lists.

Reference: ANT-2026-TY2RQF93
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/include/sepol/policydb/policydb.h |  8 ++----
 libsepol/src/policydb.c                    | 29 ++++++++++++++--------
 2 files changed, 20 insertions(+), 17 deletions(-)

diff --git a/libsepol/include/sepol/policydb/policydb.h b/libsepol/include/sepol/policydb/policydb.h
index ae125fd5..a5f8f40b 100644
--- a/libsepol/include/sepol/policydb/policydb.h
+++ b/libsepol/include/sepol/policydb/policydb.h
@@ -502,12 +502,8 @@ typedef struct scope_datum {
 	uint32_t scope;
 	uint32_t *decl_ids;
 	uint32_t decl_ids_len;
-	/* decl_ids is a list of avrule_decl's that declare/require
-	 * this symbol.  If scope==SCOPE_DECL then this is a list of
-	 * declarations.  If the symbol may only be declared once
-	 * (types, bools) then decl_ids_len will be exactly 1.  For
-	 * implicitly declared things (roles, users) then decl_ids_len
-	 * will be at least 1. */
+	/* IDs of blocks that require or declare this symbol. For a symbol
+	 * with a single declaring block, that block's ID is kept last. */
 } scope_datum_t;
 
 /* The policy database */
diff --git a/libsepol/src/policydb.c b/libsepol/src/policydb.c
index 1bb26250..5d6f3283 100644
--- a/libsepol/src/policydb.c
+++ b/libsepol/src/policydb.c
@@ -1502,24 +1502,31 @@ int symtab_insert(policydb_t *pol, uint32_t sym, hashtab_key_t key,
 				return -2;
 			}
 		}
-	} else if (scope_datum->scope == SCOPE_REQ && scope == SCOPE_DECL) {
-		scope_datum->scope = SCOPE_DECL;
 	}
 
-	/* search through the pre-existing list to avoid adding duplicates */
 	for (i = 0; i < scope_datum->decl_ids_len; i++) {
-		if (scope_datum->decl_ids[i] == avrule_decl_id) {
-			/* already there, so don't modify its scope */
-			return retval;
-		}
+		if (scope_datum->decl_ids[i] == avrule_decl_id)
+			break;
 	}
 
-	if (add_i_to_a(avrule_decl_id, &scope_datum->decl_ids_len,
-		       &scope_datum->decl_ids) == -1) {
-		return -ENOMEM;
+	if (i == scope_datum->decl_ids_len) {
+		if (add_i_to_a(avrule_decl_id, &scope_datum->decl_ids_len,
+			       &scope_datum->decl_ids) == -1)
+			return -ENOMEM;
+	} else if (scope_datum->scope == SCOPE_REQ && scope == SCOPE_DECL) {
+		/* This block already required the symbol. Keep its declaration last. */
+		uint32_t *ids = scope_datum->decl_ids;
+		uint32_t last = scope_datum->decl_ids_len - 1;
+
+		memmove(ids + i, ids + i + 1, (last - i) * sizeof(*ids));
+		ids[last] = avrule_decl_id;
+	} else {
+		return retval;
 	}
 
-	if (scope_datum->scope == SCOPE_DECL && scope == SCOPE_REQ) {
+	if (scope == SCOPE_DECL) {
+		scope_datum->scope = SCOPE_DECL;
+	} else if (scope_datum->scope == SCOPE_DECL && scope == SCOPE_REQ) {
 		/* Need to keep the decl at the end of the list */
 		uint32_t len, tmp;
 		len = scope_datum->decl_ids_len;
-- 
2.56.1

