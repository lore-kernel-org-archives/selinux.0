Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365397;
	b=tcxBEfGtQp2kdhr5tXg+z8RzpfajEw8KnVIBKInE+Jz0oclkktAzKsnOSiFOX90D9bN3
	 yDuPKy0DD4dDIwFrJS6wIf/0U/4ZIaHKi5sdIfZboK4UcpEBJ2k/Fk7k/jfp4TJT6eV2F
	 0UAN2bKez1hwXYuKpn69sd3x/R8mpexqdOKRqfmQuIRTs63EuypTAl0uf3U+jOApSWben
	 /8gbblYo69NsQhkgLIK5yBru5+SS8MFhC6tBo4EcWo/GgTBKWTeZ+lS9rR9T8Rxc01eZP
	 eooKpQ1ukYLs1084N2iL7nAZgGd32aEwkladiMo5o38NrJlDOYClejtRbZVdsMn7Uxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
	b=TnAfb5KRsY5E8/74AZcuvJyvHyYqelrterw7+XQdKm8JIszWvBTgnGF3KrAe5zgnVu9E
	 yjgou4oB7yenU4byLvjcVqSdOpGFt8RQ2+usCSaIG+QC6uZyghfISV2CtDN8d7b0zFOFg
	 1HTC98GpmrNsKRDejMUy9/MlBF3AXdv1vbTAe0L3K97G4LUmF6iyPae9DjiSUDy7u2hCV
	 8Hc6BM29BZDy62pCar9Pyx7Msv02zI8ZvXz6t/j7Lbl1yITdAfIoCqTnOSZ24ZF7cLG6o
	 FdG/YsKYVdWlIuJP54QnclZ2lnyOisr1dzTlKzd0exeS5+QwqNZWvZDntmBh0olhZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GDf/W+kY";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69635606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69635606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDf/W+kY
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c1f548f87so13295716d6.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365396; x=1797970196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
        b=GDf/W+kY0r/uk6qA1wj0Z+IE+ZwBTTQjNVYJzZsxaaLei655bzcwdJ/hMSY6I3T0nu
         wYMa1iR5tU0JGwEaFk142GS4yMik1gh2xRb2Zb22fK1v5D0eRVqmAyn8XIvghgsoeebR
         +nTmFU5FmrR9kqpOt5dyU1nqwouNlZYnNb972FglFpnx4gz7EGXG33cfDkVhxct+IApO
         /AGvC9Z2BAAfm8fF6iJnzswxZMWWmONZDHiRgzwr4ElCdgV+Y25FlzGjpn5SCHyOzZE3
         MegmwJv+e9Ba/HNIqoUeFg7MLJjv+lBwR6iw8B/lJRlDbTafpc3llbD2sc9ZYNn4yKXN
         kRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365396; x=1797970196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35uMe5zTk55IDVoErUXPULTRBzw7w+VuY8azWei4CR4=;
        b=k3Yof4HXMno++kSUkiKzwG/1lQR5Ms933V9GucumjnRkHt+KcXUVjzJUKzcVSTZCIQ
         clqfYJFZQLPWaBLsq0AdCy0AUTFlFsH6sCBMgujHzIT48+qxFNlOp5xUwf+JBTTcYP6T
         7eBF5J8axvWWMrGisqoFz+vUEfNmYHLl7II33OxhGvMm4G1rNY0GNgf8vETAE+M2/eT2
         4MPysKtYYhfbAA/hUWxVkX1/6mpEY5LpChs/9Vq+nQ8mzD9MGNJEh8aTXQMculCPs+I7
         IoeRTsHpSwZen1iy6ONfqtFhjXuzp+lpkmoIZRhZGWL7QsGj4vEuxaQZSE4gkt3ePvpB
         S7Lw==
X-Gm-Message-State: AB4q+uF/QoqDxf7/H9XIRtRD2soPdirsYVkJzBEkXK+v/ouIjNffDH7L
	watXYPmqLG7dcSaprzns0quIvVH4FsorDrVBdU93YonKteKoyrYGh00St7LgKLwe
X-Gm-Gg: AZFdTZds/n0RnHZMl+aydGLyU7UZG8FfoZxaZcWxfXJGJ3gVPgtd0xkxWq7heWVKnwg
	+q2sP1y2VlqF67/5n/EA+4urqjlOPd36s1P2Q+QAVQh6WV6jQ6hhEyfiiNh7BUrDl+Egt5VHF0J
	/gRm42lAxg2Ag72N8aKZ414H+0bAaDFwsPZhrpgdXMtv0TbGczbodx5nAwmlOMKbaI3RVKpc701
	cEA12Fcko9Amo1CQ6cQpOJiOP/cl8xn8o/GsewDwrP09vum68n7BHNAEJwmdp4OeBl92FS+e+wL
	Hl7GCkuku7s8mqN7vX0dS1NGPtIYtIXLjiqJby/zcvycaSjIzS30+Gdv055I88JbY0CCRhoFw4H
	bmUkipWEg+qI6U+I3hXO57gPA+MA0zAO4KlJHlgfk4OIGWHaa511mc1VrFHlCHB8tLp80Nsbd8A
	hnLiQjHo53lyF8ynaecxUgGqzKxv/LlBMmdUFR/JUz3sVWnRWQyia0ZSh7qYHaHpfFRrViqACxD
	RIqfIscRPBF44zj3H3eJYD+RHo49hGMAMpEwGjra0/ZHhPfDyImUwAoImc8QmymISJfrW1EPk8Z
	E8wH3WrhWqlgJZFw5x9btuX+FRhk8/vIn4Sm9Rr0aW69APYqOTOSR1UlY7XJ4Kn/W+A+7d2PF4H
	ChpdmhZmiBaA3oMyNjthaGApB8FgStlcJJ2CYi8Hu4uQaqEVgJ4x8KpNALW64XZ1w1P5XWaXXKr
	KMDNoqsfPKS0VjG5KWuG7YPnkU7esl4URxnLLIbO46ujsgiEsVZTJRJO5paMTtxsGUqhXQ/feWp
	vUgX7B0A0zgkChqFw==
X-Received: by 2002:a05:620a:a913:b0:949:ba09:c68 with SMTP id af79cd13be357-94d486a9de3mr37443385a.76.1797365396262;
        Tue, 15 Dec 2026 12:09:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 05/42] checkpolicy: warn when exclusions next to -self are ignored
Date: Tue, 15 Dec 2026 15:09:00 -0500
Message-ID: <20261215200938.397364-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

The warning for type sets without positive types skips every rule that
uses self or -self. For a neverallow or neverallowxperm target such as

    neverallow tb { -self -ta }:file write;

the set expands to nothing, and the assertion check takes an empty set
with -self as "every type except self". -ta has no effect, and

    allow tb ta:file write;

is reported as a violation. ~{ self -ta } is handled the same way. The
check is stricter than the rule reads, but nothing says why.

Warn about these two forms as well, and move their test cases to the ones
that have to warn. A set that uses self, like { self -ta }, is still not
reported, nor is -self next to a positive type or attribute.

checkpolicy currently also negates a type that follows -self, so
{ -self ta } is the same as { -self -ta } to it and gets the warning too.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/policy_define.c                |  6 ++++--
 checkpolicy/tests/test_negative_typeset.sh | 19 +++++++++++--------
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 5a1990aaadf1..768debba75f7 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -1740,12 +1740,14 @@ oom:
 
 static void check_type_set(const type_set_t *set, uint32_t rule_flags)
 {
-	if (rule_flags & (RULE_SELF | RULE_NOTSELF))
+	if (rule_flags & RULE_SELF)
 		return;
 
 	if (ebitmap_is_empty(&set->types) && !ebitmap_is_empty(&set->negset) &&
 	    !(set->flags & TYPE_STAR)) {
-		if (set->flags & TYPE_COMP) {
+		if (rule_flags & RULE_NOTSELF) {
+			yywarn("type set has no positive types and matches all types except self, other exclusions are ignored");
+		} else if (set->flags & TYPE_COMP) {
 			yywarn("complemented type set has no positive types and matches all types");
 		} else {
 			yywarn("type set has no positive types and evaluates to the empty set");
diff --git a/checkpolicy/tests/test_negative_typeset.sh b/checkpolicy/tests/test_negative_typeset.sh
index ef6839c278e8..8fa4e2af900c 100644
--- a/checkpolicy/tests/test_negative_typeset.sh
+++ b/checkpolicy/tests/test_negative_typeset.sh
@@ -9,6 +9,7 @@ trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
 
 WARN_EMPTY="type set has no positive types and evaluates to the empty set"
 WARN_COMP="complemented type set has no positive types and matches all types"
+WARN_NOTSELF="type set has no positive types and matches all types except self, other exclusions are ignored"
 PASS=0
 
 write_conf() {
@@ -202,6 +203,14 @@ expect_conf_warn "neverallow complemented" 0 \
 	"neverallow ~{ -TYPE1 } self:CLASS1 ioctl;" "$WARN_COMP"
 expect_conf_warn "neverallowxperm source" 0 \
 	"neverallowxperm { -TYPE1 } self:CLASS1 ioctl 0x1;" "$WARN_EMPTY"
+expect_conf_warn "neverallow target -self with negset" 0 \
+	"neverallow TYPE1 { -self -TYPE2 }:CLASS1 ioctl;" "$WARN_NOTSELF"
+expect_conf_warn "neverallow target complemented self with negset" 0 \
+	"neverallow TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl;" "$WARN_NOTSELF"
+expect_conf_warn "neverallowxperm target -self with negset" 0 \
+	"neverallowxperm TYPE1 { -self -TYPE2 }:CLASS1 ioctl 0x1;" "$WARN_NOTSELF"
+expect_conf_warn "neverallowxperm target complemented self with negset" 0 \
+	"neverallowxperm TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl 0x1;" "$WARN_NOTSELF"
 expect_conf_warn "type_transition source" 0 \
 	"type_transition { -TYPE1 } TYPE2:CLASS1 TYPE1;" "$WARN_EMPTY"
 expect_conf_warn "filename type_transition source" 0 \
@@ -233,6 +242,8 @@ expect_conf_clean "neverallow -self" 0 \
 	"neverallow TYPE1 { -self }:CLASS1 ioctl;"
 expect_conf_clean "neverallow ~self" 0 \
 	"neverallow TYPE1 ~self:CLASS1 ioctl;"
+expect_conf_clean "neverallow attr -self with negset" 0 \
+	"neverallow TYPE1 { ATTR1 -self -TYPE2 }:CLASS1 ioctl;"
 expect_conf_clean "allow target self with negset" 0 \
 	"allow TYPE1 { self -TYPE2 }:CLASS1 PERM1;"
 expect_conf_clean "allow target negset with self" 0 \
@@ -241,14 +252,6 @@ expect_conf_clean "allowxperm target self with negset" 0 \
 	"allowxperm TYPE1 { self -TYPE2 }:CLASS1 ioctl 0x1;"
 expect_conf_clean "neverallow target self with negset" 0 \
 	"neverallow TYPE1 { self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallow target -self with negset" 0 \
-	"neverallow TYPE1 { -self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallow target complemented self with negset" 0 \
-	"neverallow TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl;"
-expect_conf_clean "neverallowxperm target -self with negset" 0 \
-	"neverallowxperm TYPE1 { -self -TYPE2 }:CLASS1 ioctl 0x1;"
-expect_conf_clean "neverallowxperm target complemented self with negset" 0 \
-	"neverallowxperm TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl 0x1;"
 expect_conf_clean "type_transition target self with negset" 0 \
 	"type_transition TYPE1 { self -TYPE2 }:CLASS1 TYPE1;"
 expect_conf_clean "filename type_transition target self with negset" 0 \
-- 
2.56.1

