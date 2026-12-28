Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492069;
	b=Xes524xLBEiBvV0Iz6NRYGG+lkHPNy9NlcZ1TbuJHFX1MeraJM0pF8c9SQoHuND/pVtI
	 p46LtS73pWey9BnxZ4KgElFEG///qS9y51kaLf60UNwCfWuB1sRiJ30zBnG5tETeFS+5v
	 QYxGyIl31F17mXz0BfQVPBB9uQRe4XfeII97QrWEB+znffLHpfL+9gdlrZGiwaj9uilli
	 H+/5l6UcMBvmEiZ51h4s4tS7IFzgMXJm619EFQzdlehK+0urESMoSAScnG5gC5BbzasgN
	 qx/XRoKi86tece953qDQQENIbfRMRx1/bHoymc3nMsw6Qg5f3BHIG4Of6bYSjWL3b0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9fUz4D+ZvL5RIPX0Pb8C6f1ihY/47IB9PzEeNjRBXWs=;
	b=uQ7j0zEeNk3N0W5Q2cdrO3C0m86/49c+ISe8fNv8CwsBhF9pvWFcT4Qw2LN4NX95DSmi
	 FqAe1GFZiPdlKc6Ep/jTdQ7Xwos0uU3Jxt51sKXKO/43RPNrj1nVyWpvXdZ+J1NhPoh0A
	 aZEq/brzTInv1crwSedGdIGHuQjF7NN0f32k8Y6ETy/0FzCLEA6J42gwDGGvFFurI2rX2
	 uCOmpMnCA9vIZURelv9yTZunXD2Op9jMT7/llAp1T8Lu6fcLJIMWWF+gjUMLklrL+MYPL
	 oP2CJ+kQmRE7lSbZxnqqdqWdn4Bxsz/rwHx3ZXMJ55dj1ZnLcQKrfDuPHQZMUAVqlJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zwX/m17w";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC57606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC57606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zwX/m17w
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952c36154ceso565324585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492068; x=1799096868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9fUz4D+ZvL5RIPX0Pb8C6f1ihY/47IB9PzEeNjRBXWs=;
        b=zwX/m17we5Tas1ZwY0o4Tkflg5AytFqDjIAmgca0Ro7bX0YADZMxkb5gwCF9EXDCrq
         xKOKXfEOwRlMs7qTkg3tKkukEtk7lcgm6tvZCpsJ0IRus2MGfmS2eml3tkoOpsaNdg0c
         BqlfYrTZgq3WhK1JefNX9cI8maQuBZ0h0n1JTgaZWJYbFxOWwjam9WTrWawWECWms5F/
         zvomq7pPAbMpbdF2yEqYPojOC3KusvPyHy3yEOCIKBcv4wYhXdQ1tkcumxWOhDwHyiqq
         4Ma91K9S0War9RRHXcooRRxkk8vogq3J4kwx5VCXu1BTxgs2bqDZMGi16udu6bQvut+L
         mrOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492068; x=1799096868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9fUz4D+ZvL5RIPX0Pb8C6f1ihY/47IB9PzEeNjRBXWs=;
        b=rnzVpLcI6ZhrfwYwQSg+cFNDvEAFyWe2aha8kQ/nGMU8JBPcV076llGVcA6bcE4nKZ
         sTdQufx85KI7BVvCrXC28ViOu8Bu3dbr0Dtvfk9CBxJ+9Su+MYD7+U2iDAeM0leuyAqU
         fZKstl1A6UtuINhHHYzjSj8pyf/AFcclYci1NEAoh9FCBAok7DKZZ1Pf1CyU0J2YQdzt
         EIV3IyyGMlEvN61qimdFIcnBLUoe71DMMVQiHhUEtLm1e6OjY0NjyhCYxbTLkiVC8qVJ
         1dVIHGor/fn6Bsb3l0ErclH8R79QETQP8auW9UHkPJttWTqHPgAW7CUnGG0oO5aI+jwO
         3EeQ==
X-Gm-Message-State: AB4q+uE1ieMnYfcT2FxkskzKUw9ChoSmICLkGve3WTIgykRZs16qCmV5
	zqB1MmXTH1yt5u1a/66k8MoXfVjDkpX4KNPszAunIn1L3EmikVLv3hO5nfx1P8Tj
X-Gm-Gg: AZFdTZfjWYmMpNhv3h/ZNaBWBMRL/TyN0ZLGYVI6ghuIjPJGvTI6UyfvNqhUSydg4Sl
	ZfO0RVX9ZRFdSVcdbRnvASTf8hG5VhF8oAqyKEyS2FI5FwdrJluPhx2sE9mZ0yYrj4T5sqc31YI
	RozR0KvRP7eyA22GeSA9ynoQSFkXj5hz26NVPEq6gpvsmELjHKhNpijLedsQOtxY6kUxuoWszyM
	qL8gocOR8lrGhZIzeBgEdmSZMEQFgMTxMsijXUUDsOqJl6l5cMTYzpZjuGsEuj9AT+Kmw/0i5ay
	yyDvpCW6yPEIsq7hWY64QneYa0FeLM4VByTddLOqQcv+5BYkSdqcFSVShimC+5YBmQZZZ0TVhdk
	gUyp/UYEgD0qf+XGFTtKh+8uJZ2nubIyjj9zL4P+d2ufH0SxGxU18eTKumztZAQMgXoYje4Y8V6
	L4Ix9wi39JQB55sShZ5qTbo2jc30nhk3CikjUXeFLEqQWxYNG8FDRMDLnD2nvPDXDYQVhjTKUBz
	QfozOgAjuEFslhFj9cy1wGyhBhjpOXaVgSy6/UMmfy58IJjh93wKhnbc9VZGE8wT1OhKk5UfiIt
	v7My3QXO/6p1cmeNDXI2PLxxOIxoAZInLQ9mFb4VOr6MXo5RDN/otCCWcAwJHZOcesLAGXmtZId
	b99sr4SE+D5OPdRN9mpz0sl1pcc6Z2IkpWQrKBoasv1l86OJiZybP+xlGmOEHhx6j1/pUw48IHk
	BcE6hCeacogC1KNhvnFGbqcXV5CWQQjIr4P1UyC7fD4erPtJGjzS91AP5XlVnqzd40+UufkQ==
X-Received: by 2002:a05:620a:4809:b0:93e:942f:b8b1 with SMTP id af79cd13be357-9562c5d0e9cmr3930349485a.64.1798492067724;
        Mon, 28 Dec 2026 13:07:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 064/423] secilcheck: warn of a neverallow on an attribute without types
Date: Mon, 28 Dec 2026 16:00:15 -0500
Message-ID: <20261228210648.3758819-64-stephen.smalley.work@gmail.com>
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

secilcheck finds no violation of a neverallow rule that names an
attribute with "expandattribute ... true" in a policy that checkpolicy
has built, although the policy allows what the rule forbids:

    $ cat rules.cil
    (neverallow untrusted_domain shadow_t (file (write)))
    $ secilcheck policy.bin rules.cil; echo $?
    0

checkpolicy writes such an attribute into the binary policy with its
name and without its types.  The rule then names an attribute that is
there, covers no type and cannot be violated, and nothing says so.  An
attribute that never had a type looks the same in the binary policy.

Warn of each neverallow rule that has such an attribute as its source
or target:

    The neverallow is not checked: attribute untrusted_domain has no
    types in the policy at rules.cil:1

The exit status stays as it is.  The warning has the level CIL_WARN,
so let secilcheck show warnings without -v, and describe in the manual
page how the rule can be checked: with the types of the attribute
given in a typeattributeset statement.

Reference: ANT-2026-CBJ21ZBV
Fixes: 2a36bc09012f ("libsepol: Add a function to output CIL declarations from a binary policy")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c          | 27 ++++++++
 secilc/Makefile                        |  1 +
 secilc/secilcheck.8.xml                |  1 +
 secilc/secilcheck.c                    |  3 +-
 secilc/test/test_expanded_attribute.sh | 87 ++++++++++++++++++++++++++
 5 files changed, 118 insertions(+), 1 deletion(-)
 create mode 100644 secilc/test/test_expanded_attribute.sh

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 081f33d0531e..48ae1eeb715b 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -5681,6 +5681,31 @@ exit:
 	return rc;
 }
 
+/*
+ * A rule on an attribute without types covers nothing and cannot be violated.
+ * That is what a binary policy has of an attribute that was expanded when
+ * the policy was built: checkpolicy keeps its name and not its types. The
+ * rule may well be violated by the types that the attribute had, so say
+ * that it is not checked.
+ */
+static void cil_warn_neverallow_attr(struct cil_tree_node *node,
+				     struct cil_symtab_datum *datum)
+{
+	struct cil_typeattribute *attr;
+
+	if (NODE(datum)->flavor != CIL_TYPEATTRIBUTE)
+		return;
+
+	attr = (struct cil_typeattribute *)datum;
+	if (attr->types == NULL || !ebitmap_is_empty(attr->types))
+		return;
+
+	cil_tree_log(
+		node, CIL_WARN,
+		"The neverallow is not checked: attribute %s has no types in the policy",
+		datum->fqn);
+}
+
 static int cil_check_neverallow(const struct cil_db *db, policydb_t *pdb,
 				struct cil_tree_node *node, int *violation)
 {
@@ -5701,6 +5726,7 @@ static int cil_check_neverallow(const struct cil_db *db, policydb_t *pdb,
 	rule = __cil_init_sepol_avrule(kind, node);
 	rule->next = NULL;
 
+	cil_warn_neverallow_attr(node, cil_rule->src);
 	rc = __cil_add_sepol_type(pdb, db, cil_rule->src, &rule->stypes.types);
 	if (rc != SEPOL_OK) {
 		goto exit;
@@ -5718,6 +5744,7 @@ static int cil_check_neverallow(const struct cil_db *db, policydb_t *pdb,
 			goto exit;
 		}
 	} else {
+		cil_warn_neverallow_attr(node, tgt);
 		rc = __cil_add_sepol_type(pdb, db, tgt, &rule->ttypes.types);
 		if (rc != SEPOL_OK) {
 			goto exit;
diff --git a/secilc/Makefile b/secilc/Makefile
index 3f0b662810f1..5ec99a59c01b 100644
--- a/secilc/Makefile
+++ b/secilc/Makefile
@@ -44,6 +44,7 @@ test: $(SECILC) $(SECILCHECK)
 	$(CHECKPOLICY) -b -C -M -o opt-actual.cil opt-actual.bin >/dev/null
 	$(DIFF) test/opt-expected.cil opt-actual.cil
 	sh ./test/test_pipe_input.sh
+	CHECKPOLICY="$(CHECKPOLICY)" sh ./test/test_expanded_attribute.sh
 
 $(SECIL2CONF): $(SECIL2CONF_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/secilc/secilcheck.8.xml b/secilc/secilcheck.8.xml
index 279322a5bdf5..c166d36a4da7 100644
--- a/secilc/secilcheck.8.xml
+++ b/secilc/secilcheck.8.xml
@@ -32,6 +32,7 @@
 
    <refsect1 id="description"><title>DESCRIPTION</title>
       <para><emphasis role="italic">secilcheck</emphasis> invokes the CIL neverallow checker with specified <emphasis role="italic">argument</emphasis>s.</para>
+      <para>A neverallow rule on an attribute that has no types in the binary policy covers nothing. <emphasis role="italic">secilcheck</emphasis> warns that such a rule is not checked, and its exit status is not changed by it. <citerefentry><refentrytitle>checkpolicy</refentrytitle><manvolnum>8</manvolnum></citerefentry> writes an attribute with <emphasis role="italic">expandattribute</emphasis> set to true into the binary policy without its types. To have the rule checked, give the types of the attribute in a <emphasis role="italic">typeattributeset</emphasis> statement in one of the <emphasis role="italic">file</emphasis>s.</para>
    </refsect1>
 
    <refsect1 id="options"><title>OPTIONS</title>
diff --git a/secilc/secilcheck.c b/secilc/secilcheck.c
index d21a1fcd590a..03090598332b 100644
--- a/secilc/secilcheck.c
+++ b/secilc/secilcheck.c
@@ -206,7 +206,8 @@ int main(int argc, char *argv[])
 	int qualified_names = 0;
 	int opt_char;
 	int opt_index = 0;
-	enum cil_log_level log_level = CIL_ERR;
+	/* a warning can say that a rule is not checked at all */
+	enum cil_log_level log_level = CIL_WARN;
 	static struct option long_opts[] = {
 		{ "help", no_argument, NULL, 'h' },
 		{ "verbose", no_argument, NULL, 'v' },
diff --git a/secilc/test/test_expanded_attribute.sh b/secilc/test/test_expanded_attribute.sh
new file mode 100644
index 000000000000..18206f41bd90
--- /dev/null
+++ b/secilc/test/test_expanded_attribute.sh
@@ -0,0 +1,87 @@
+#!/bin/sh
+#
+# checkpolicy writes an attribute that has "expandattribute ... true" into
+# the binary policy with its name and without its types. A neverallow rule on
+# it covers nothing there, whatever the types of the attribute are allowed.
+# secilcheck has to say that the rule is not checked.
+#
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+SECILCHECK=${SECILCHECK:-"${BASEDIR}/../secilcheck"}
+CHECKPOLICY=${CHECKPOLICY:-checkpolicy}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+fail() {
+    echo "FAIL: $*" >&2
+    exit 1
+}
+
+cat > "$tmp/policy.conf" << 'EOF'
+class process
+class file
+sid kernel
+class process { transition }
+class file { read write }
+attribute expanded_domain;
+expandattribute expanded_domain true;
+attribute kept_domain;
+attribute empty_domain;
+type kernel_t;
+type app_t, expanded_domain, kept_domain;
+type shadow_t;
+allow app_t shadow_t:file write;
+allow kept_domain shadow_t:file read;
+role system_r;
+role system_r types { kernel_t app_t };
+user system_u roles system_r;
+sid kernel system_u:system_r:kernel_t
+EOF
+"$CHECKPOLICY" -o "$tmp/policy.bin" "$tmp/policy.conf" > /dev/null
+
+# check STATUS WARNED-ATTRIBUTE RULE...: run secilcheck on the rules, and
+# compare its exit status and the attribute that it warns of ("" for none)
+check() {
+    status=$1
+    attribute=$2
+    shift 2
+    printf '%s\n' "$@" > "$tmp/rules.cil"
+    rc=0
+    "$SECILCHECK" "$tmp/policy.bin" "$tmp/rules.cil" 2> "$tmp/error" || rc=$?
+    if [ "$rc" != "$status" ]; then
+        cat "$tmp/error" >&2
+        fail "status $rc, expected $status: $*"
+    fi
+    warning="attribute $attribute has no types in the policy"
+    if [ -n "$attribute" ]; then
+        grep -qF "$warning" "$tmp/error" ||
+            fail "no warning of $attribute: $*"
+    elif grep -qF 'has no types in the policy' "$tmp/error"; then
+        cat "$tmp/error" >&2
+        fail "warning: $*"
+    fi
+}
+
+# an attribute that has its types in the policy is checked
+check 255 '' '(neverallow kept_domain shadow_t (file (write)))'
+check 0 '' '(neverallow kept_domain shadow_t (process (transition)))'
+
+# an expanded attribute is not, as the source or as the target
+check 0 expanded_domain '(neverallow expanded_domain shadow_t (file (write)))'
+check 0 expanded_domain '(neverallow shadow_t expanded_domain (file (read)))'
+check 0 expanded_domain '(neverallow expanded_domain self (file (write)))'
+
+# an attribute that never had a type looks the same in the policy
+check 0 empty_domain '(neverallow empty_domain shadow_t (file (write)))'
+
+# a violation of another rule is still found
+check 255 expanded_domain \
+    '(neverallow expanded_domain shadow_t (file (write)))' \
+    '(neverallow kept_domain shadow_t (file (read)))'
+
+# with the types given, the rule is checked
+check 255 '' '(typeattributeset expanded_domain (app_t))' \
+    '(neverallow expanded_domain shadow_t (file (write)))'
+
+echo 'PASS expanded attribute'
-- 
2.56.1

