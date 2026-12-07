Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663618;
	b=sd4d/citlcRw8ZpfHEOl41IH5LGbBT8vvSifz2PdCPTqXOV/x217NlvDN35j30aJYuQh
	 UdUj1AuwWqIH1IyxOoUHowJ2jYi+rIwYfeG1t6wo/uFSOvHfLI0ig0ncJDSt/NT9SmdGZ
	 3QUyhlN0I4ZiNtNVxg0ubm5EE2x3Bkb+ydrgBAHf+gQIGgHweaGugdptgti+8G+nhZocB
	 uqao7UmKd+9spY4HOT0aNtzziAVpUuO2YukkJKWuxBrDYs1TQ2p/+hyC1iq6xaTdOMiV+
	 melo7QjioTsjqb4CWXmTUO2wq1Nl91cNwGpFtsvUi0pHt/RtHX8bzSarJqUiRHMq6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
	b=XotfGQF+8YtwhXeP27LHd+ughru9sAhrEAwT9D1HtYkkrAEAXMqWPrkCgORgPiDKVWxv
	 LCTKWNQACJb6TVMfwQNFvJbprsR1OPDf3rVPCmqrBPmcLg2lw+xSLHuIvtUMHArW7qkyq
	 7OqQRwq1k0UQp2ELX5q5Ek1XX4uETNQvC4eq978qgOOzYh0cXTnZTfXK2NNkpVCep+s4t
	 EMQX09GaCa1C6lByOppnUcTdEBzOpkkOSZKl8vAkXQjrIbjHIyxkqnrvqeDP1uPYoR737
	 f8cz5B3YW5/EgH1rRMNvs+0QT7mBxf6kq4HGEAqbsm09CeA8t25I04mu6pjqRwT0pVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKkAVMnV;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CA5606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKkAVMnV
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9496317b730so413352185a.1
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663617; x=1797268417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
        b=GKkAVMnVKKsgYr+wLZcZPapNvLTkK1X88Lv6MEd3QCi9g6qMsB3DIM6XXVzojMYfJ/
         EKAHLLk+0iT4gqjoqEpI1UsM+VdnXtBh7/3mksAO/7UlTinsS7ssIEwr6clapky9SJ0n
         Lgz1v6W5cE0ur2rHx+jMGiov/lh0Qh4HvWbrObSr9t+Tre4+5fi3ZjNTuwFQLKYOFnR7
         bWAGG67nfqPGYYNXnkTa+cA/zs93bIHkOVgzd5lxZWEjY8z0Ak26V34yZmcEv0ppe7dD
         lacR9/PCYpGk57Gs4dSjkKI1fSpvA1EScH8y2nZ2tPjh0yRPlbPKctHJ7QvNl92yhTwZ
         cL0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663617; x=1797268417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
        b=g3uDr9a+rUsM0CHSwT7DGnIR75BhCl4C4Cm2x8SCvBJTpjEakO6EJH2qtalErT+gXU
         Y/7jaqBu89gfY39zJv96Lq7qpUIBH7pdkwBm4BZFvjtADH95SpLcB55x28YNQs+8SqT4
         2R/vJYVLcpUrN6gWKku91gYqVXvteCw1CjYqtqK08EbuHxUtoRfMO4GMkQKnPuXVIL/S
         nCsrM8NotknAk51xVcJuFHy75MojI4J4kB61AWoxx40WVu5UoJuqttf2ZLpjkDAhNN9J
         yOgoDa9mNv1Wz2mE/y//H11VZA20Vj3NHavX+xlGMWCcUQhXq3ctdF/Qb+I2a9TOmOhT
         ZIZA==
X-Gm-Message-State: APuU4Z8GNdJ5FBcLOc3hmXvUA0ryqy5Hn6TZTQIQXXnHw3vSJX2Ha01y
	J/CDP7HsCZFyHw4iSGjM8hB9sEz2wN0XB5hGwatTVbY9sGLTeVAp50QwAkal4zX+
X-Gm-Gg: AZFdTZfBuKxqejzfmXW0W+vsqZEDN7Tq71B64Nq5x9uMIhoCfw1hwel9Bu2TzkUrEAe
	j2nA7TxgfC/dh8/HpH/lXhzzVrgXt4SmHN8gcBlMDH01lRxg4eawQpQ9pIQEecL74toaJpM4cFX
	TpGVvbR2Y09L4XJf7lqOOWnWV7Hr0q7fcd/aVCRJWAgEi/K5Q72hyc0vcxzVKI889lD0Iu1Z+RJ
	wDecU/1vJt3nyfstsKcGivhFGP3vGiZndyFuxFrmHLBauwsSxPzS979GR9FOZryWPHKjI2AOThi
	HusjoAeT+ZglfDhkP/sSsII44Y05N82g2734nGVTBh+Q701iRya71wC9A2sAewA+TSotWSxY1hi
	b4+JPnA2kjmuFan2sbHVQUIF03GlRP+dLFWxzoHYdTdYWnhWPx00Pwo16NYERZAyRYDdilB0aLH
	2WYvUW1fv1H+wJPDMglNKGo6f0X+gray7jCEmN18iazD7nQb9FQxQIPDMRhCv1uflQutxxSutR4
	lw/UZPRyHqKN+Tyg0P0dvU8YgQ5TXKkVwfxDff5NuLees29ZlQQnl01pU6oacwRYR/jB1zq/pI4
	9geACC/NkaR0FLPSzBjZmw1M8y0gTxVZLSM9nFIy7LDu1EBD/ghavMJpYqO+sK7dK02JvOuebPI
	7nMuYmsMEY0DvyhMvwz/Ts/1+JLhKbcQk42FrnzjU1xNV4nQ3oX2PhZ2MDZljRl96AXdXi+wNwc
	0e7bvhr3BXTTMVHX63qbn3ygsAyW8sPtmXYosF5inL3mBixQ==
X-Received: by 2002:a05:620a:198e:b0:946:2a0:a11b with SMTP id af79cd13be357-94a82804612mr1558802885a.35.1796663616858;
        Mon, 07 Dec 2026 09:13:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4a379asm980839085a.19.2026.12.07.09.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/4] libsepol,checkpolicy: do not count a typealias as a declaration of its type
Date: Mon,  7 Dec 2026 12:13:11 -0500
Message-ID: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Keep the primary type out of the block declaration bitmap when
processing an alias. Check the declaring block directly for aliases;
regular types and attributes still use the declared bitmap.

Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
Reference: ANT-2026-TY2RQF93
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                         |  1 +
 checkpolicy/module_compiler.c                |  7 ++
 checkpolicy/tests/test_type_enabled.c        | 21 +++--
 checkpolicy/tests/test_typealias_optional.sh | 89 ++++++++++++++++++++
 libsepol/src/avrule_block.c                  | 11 ++-
 5 files changed, 123 insertions(+), 6 deletions(-)
 create mode 100644 checkpolicy/tests/test_typealias_optional.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 9d5b7123..c6460dfe 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -57,6 +57,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_conditional_count.sh
 	./tests/test-type-enabled
 	sh ./tests/test_multiple_decls.sh
+	sh ./tests/test_typealias_optional.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/module_compiler.c b/checkpolicy/module_compiler.c
index 07f2b3bd..e87b519d 100644
--- a/checkpolicy/module_compiler.c
+++ b/checkpolicy/module_compiler.c
@@ -193,6 +193,13 @@ int declare_symbol(uint32_t symbol_type, hashtab_key_t key,
 		return ret;
 	}
 
+	/* As for symtab_insert(), no dest_value means that the symbol is
+	 * not primary (i.e. an alias).  datum_value then is the value of
+	 * its primary, which is not declared here. */
+	if (dest_value == NULL) {
+		return ret;
+	}
+
 	if (ebitmap_set_bit(decl->declared.scope + symbol_type,
 			    *datum_value - 1, 1)) {
 		return -3;
diff --git a/checkpolicy/tests/test_type_enabled.c b/checkpolicy/tests/test_type_enabled.c
index c05feb13..6c3e5a99 100644
--- a/checkpolicy/tests/test_type_enabled.c
+++ b/checkpolicy/tests/test_type_enabled.c
@@ -24,10 +24,17 @@ int main(void)
 	assert(hashtab_insert(p.scope[SYM_TYPES].table, name, &scope) == 0);
 	assert(hashtab_insert(p.p_types.table, name, &type) == 0);
 	p.decl_val_to_struct = index;
-	/* Types, attributes, and aliases use the declared bitmap, not merely
-	 * the presence of an enabled block in the mixed scope list. */
-	for (unsigned int flavor = TYPE_TYPE; flavor <= TYPE_ALIAS; flavor++) {
-		type.flavor = flavor;
+	/* Types and attributes use the declared bitmap, not merely the
+	 * presence of an enabled block in the mixed scope list. Aliases are
+	 * not in the bitmap, where their value stands for their primary:
+	 * they are declared by the last block of the list. The kind after
+	 * TYPE_ALIAS is an alias that shares the value of its primary. */
+	for (unsigned int kind = TYPE_TYPE; kind <= TYPE_ALIAS + 1; kind++) {
+		const int alias = kind >= TYPE_ALIAS;
+
+		type.flavor = kind > TYPE_ALIAS ? TYPE_TYPE : kind;
+		type.primary = kind <= TYPE_ALIAS;
+		type.s.value = kind == TYPE_ALIAS ? 2 : 1;
 		for (unsigned int enabled = 0; enabled < 8; enabled++)
 			for (unsigned int declared = 0; declared < 8;
 			     declared++) {
@@ -43,12 +50,16 @@ int main(void)
 				}
 				for (unsigned int order = 0; order < 6;
 				     order++) {
+					unsigned int declaring = declared;
+
 					for (unsigned int i = 0; i < 3; i++)
 						ids[i] = orders[order][i];
+					if (alias)
+						declaring = 1U << (ids[2] - 1);
 					scope.scope = SCOPE_DECL;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) ==
-					       !!(enabled & declared));
+					       !!(enabled & declaring));
 					scope.scope = SCOPE_REQ;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) == 0);
diff --git a/checkpolicy/tests/test_typealias_optional.sh b/checkpolicy/tests/test_typealias_optional.sh
new file mode 100644
index 00000000..9c839aa1
--- /dev/null
+++ b/checkpolicy/tests/test_typealias_optional.sh
@@ -0,0 +1,89 @@
+#!/bin/sh
+set -eu
+
+# A typealias statement declares the alias, not the type it names. An
+# optional block that requires a type and gives it an alias must not count
+# as a declaration of that type.
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/typealias-optional.XXXXXX")
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+cat > "$tmp/prefix" <<'EOF'
+class file
+sid kernel
+class file { read write }
+type source_t;
+type ordinary_t;
+allow source_t self:file read;
+EOF
+cat > "$tmp/suffix" <<'EOF'
+role role_r;
+role role_r types { source_t ordinary_t };
+user user_u roles role_r;
+sid kernel user_u:role_r:source_t
+EOF
+
+# compile NAME: compile the statements on stdin and decompile the result
+compile() {
+    cat "$tmp/prefix" - "$tmp/suffix" > "$tmp/$1.conf"
+    "$CHECKPOLICY" -o "$tmp/$1.bin" "$tmp/$1.conf"
+    "$CHECKPOLICY" -b -F -o "$tmp/$1.out" "$tmp/$1.bin" > /dev/null
+}
+
+# check NAME EXPECTED STATEMENT...: the statements must compile to the same
+# policy as EXPECTED, which is written without optional blocks
+count=0
+check() {
+    name=$1
+    expected=$2
+    shift 2
+    printf '%s\n' "$expected" | compile expected
+    printf '%s\n' "$@" | compile "$name"
+    if ! diff -u "$tmp/expected.out" "$tmp/$name.out"; then
+        echo "FAIL $name" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+# absent_t is declared only in an optional block that is disabled
+absent='optional { require { type missing_t; } type absent_t; }'
+typealias='typealias absent_t alias absent_alias_t;'
+allow_write='allow ordinary_t self:file write;'
+allow_read='allow ordinary_t self:file read;'
+
+# Neither the block that gives absent_t an alias nor another block that
+# requires absent_t is enabled, whatever the order of the blocks.
+check absent '' \
+    "$absent" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "optional { require { type absent_t; } $allow_read }"
+check absent_last '' \
+    "optional { require { type absent_t; } $allow_read }" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "$absent"
+# The else branch of the aliasing block is taken.
+check absent_else "$allow_read" \
+    "$absent" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "else { $allow_read }"
+
+# An alias of an available type is declared by its block and can be
+# required by other blocks, before and after its declaration.
+typealias='typealias ordinary_t alias ordinary_alias_t;'
+allow_write='allow ordinary_alias_t self:file write;'
+check present "$typealias $allow_write" \
+    "optional { require { type ordinary_t; } $typealias $allow_write }"
+check required_before "$typealias $allow_write" \
+    "optional { require { type ordinary_alias_t; } $allow_write }" \
+    "$typealias"
+check required_after "$typealias $allow_write" \
+    "$typealias" \
+    "optional { require { type ordinary_alias_t; } $allow_write }"
+check required_optional "$typealias $allow_write $allow_read" \
+    "optional { require { type ordinary_alias_t; } $allow_write }" \
+    "optional { require { type ordinary_t; } $typealias $allow_read }"
+
+printf 'PASS %s typealias in optional block cases\n' "$count"
diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
index 7293b6fc..fdb31db3 100644
--- a/libsepol/src/avrule_block.c
+++ b/libsepol/src/avrule_block.c
@@ -166,10 +166,19 @@ int is_id_enabled(const char *id, const policydb_t *p, int symbol_table)
 
 	if (symbol_table == SYM_TYPES) {
 		const type_datum_t *type = hashtab_search(p->p_types.table, id);
-		uint32_t i;
+		uint32_t i, last;
 
 		if (!type)
 			return 0;
+		/* Aliases are not in the declared bitmaps, where the value of
+		 * an alias can be the one of its primary. An alias can only
+		 * be declared once, by the last block on its scope list. */
+		if (type->flavor == TYPE_ALIAS ||
+		    (type->flavor == TYPE_TYPE && !type->primary)) {
+			last = scope->decl_ids[len - 1];
+			decl = p->decl_val_to_struct[last - 1];
+			return decl != NULL && decl->enabled;
+		}
 		/* The scope list can also contain requirements. Only an enabled
 		 * declaration can make a multiply declared type available. */
 		for (i = 0; i < len; i++) {
-- 
2.56.1

