Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492172;
	b=H9HSPMzMl0rKDHH+4wemNrMDycm+0akEIDNbvnx8JXz7ESFijgbkr5iaL7Ks/KN8QnL1
	 J1AJRd+d3sk8iUzRyWeI+XLZtMsO+hvdi+gmGfhGTwpxmqaNvflYFD/6wTs/qpTkIug+L
	 RHrQvd/nRIgm5UN0+QYmvXixSlLoSm2tYkqUJf5TWSLHa5JOhRjTJlEDC7Mc1a6Qt63uO
	 /5K9RZCEAQCBJ+PdvjWTVYp1Wgsxw9OWQi+BTXfAy3kASbhI24kBpL9NM7hwJBlL8uJ9q
	 SZKTnjOGV1uURw1CTDXkilEirBXvtNBW7zgpsAW7kXRjMwItlLcoA1rx/kFfaYQo+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pX5V9SmwQXjvkqYMGM7jPbCCRmYBpd866yhcsd8pPhI=;
	b=wXd/mQ8FiJMXPncdFdbcmcwCxAatDY1qhbIIS0klouTvE3momwyPp8mMwsu/jLt8LR9L
	 Bfda0YNtHCL4H7zV/feM6bVjiuVzJQQ7QMljun6B+aLk/3TQzkq7Fx5752Bjlo29Vw/Re
	 b+rA4PH5BuYeVX+ZN8Kre507Mkh1skSt3Z79Dqq/BMNHjO+IGWq5CPfdzSWuLtZCVz3/b
	 /ERqDhcEyWJf6g3D5WA8Ap90s9n51KY3sGskBjFuwNFXEaWrNxKQjI5R/KR/Q7pjv3TkY
	 cpYI+/UlQTP8cBcVHoA+ox8xGOAGvz6yrJK9hwp60wddqzNtlGrL75gtV8z/31CZZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6B58nOf;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8185606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8185606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6B58nOf
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95284f2cf2aso575207985a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492171; x=1799096971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pX5V9SmwQXjvkqYMGM7jPbCCRmYBpd866yhcsd8pPhI=;
        b=L6B58nOfv7CKGe/enHs8J0xPd2falxMeqLGAkpi707zRKTIxFKyh95ymLkpyw+Hxyd
         6QVmKuQkxiAiN05LNs5YDJLB/nGYPjbjGRMwmvKlUEc0YoFbAgz/9NBJbRGZEkWnBde1
         U8ImiATCDmZHxbQeTmqH5npYucbLity9qNDRr2HrGTWBDydtO4IbMG6pdkzuk2TPZj80
         mIBV65lsSKJ7942udDkXjUootTJEnen/2t+ZLwcA0xj7gqZeTBImf3EQVa4zH/fRp0CK
         jLWWVtrO/4jQ8GVJY1cj3x9bE3xtxxRvinjwcqE/sEpiPFW9lrGs8TzLtrzIMP9AMfp6
         OGCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492171; x=1799096971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pX5V9SmwQXjvkqYMGM7jPbCCRmYBpd866yhcsd8pPhI=;
        b=rtzMkvGbZ8rS0GCZCcrMEMK0rWsgjM5jDasu38jSZFDJL1qHSkSPIydu7TaJGPtcY1
         0S5OZ3vNYebK+yjZ/rhgcU7TcevNjl53SO5R6VSBzM31nKDVft5KSvQIyjEaTdY47Qk0
         gh6ywcEnsCF3ZW43kMXvo0N03UlNPGHz+jKbni4Hl5IGfwdzOm0vM1gcPrq7d+QSzXS/
         4WgbSCafwU3F44yfT3CM48R7k5zvyIWsBtcIJ+a7W02le3vR8qzg5BGDamndoHQyKPPB
         eKbpeNKetqx8zzdJwKUHX3QfiFYroEm93QyHddj8lswm3DdzvlEkgLGA+wvbCFhcerrp
         odhg==
X-Gm-Message-State: AB4q+uH3y+EM8NG4GW02WLOjrWp2gtPE1SH70NkFZoiob06EjLBWbSXU
	aLs6Mh96HwYYf3Z22QfseM0w2qVmLjUBLo8FkjiXvecZFY5TG7tHCdfuMlCh0/2l
X-Gm-Gg: AZFdTZerThsKvVikMRQut1TaY9SvHPsFHSFixB773Zqfj3GNWBls05LLwa5KH3BgS5Z
	cwwXt49Si+rBFWW+aZMySN8iPxXE9SQv49RSzXwwWeR17s0Fy06HyEkAArhZojoDTiHwD8NK9Ay
	p0P8e3HlEt8TqOjpLXskhfwexhW1pagiGL7d63Eba+ZoP4C9E5S0WRjDNEAruey9B+6TN9iAhAR
	FTRg3uoXrwpSsn5oy2Tzx0zd0lKmaXFyBDMg6m0YzPsGnsglWTpvtcmqVyLKZdPqFArciYxOWGr
	HBSopPUk5ES8jgHGah7GOmjpSabD2pgmx0+fCiSJzIVqxavfHnZJ5fTSrgRVXAPVAQ8TJYywMDR
	Q9KcBDjbjS5wDzBnjVC1bWhlWoT41OuctbXigB1MPik3aIUkZA7S+UizJtlV4rGBB8Hkwj6hlyz
	/rNL5ScKdlEie+wL2TnKymPIdcivCYPz1WBfcPQ+gogJVgEuMVOmJ6cCv0cgDyNGccnNcoeMyY0
	ogG+opy9Bg2Wzk7touO8WJlZcXZFJg9Yg+1Zv8tRLmawePdmG3nr2LTCViUr+fP7m22F6iZu5aC
	ZJKD4XZImq06j4f+tSRjn3v+A/40UcxogH3NIjmFA5OGFqU43yHRq8z+y9JNBWOnYg9mr3p5kiV
	ER696ppP0qNBRIADUCVpQCeiGsWGQYAaqKnEysyzH31WHY0TedzvgiLQUcmdR1WO0Z0FJW93/Oi
	CH63u69Lxdtu1voBnNUKnXTPYzS1U3zZbcYX+RYsl9Z5+KZfU0dImUMOxit7XLaZJ0edRV
X-Received: by 2002:a05:620a:258b:b0:953:2649:e496 with SMTP id af79cd13be357-9562ce9a2b6mr4032592785a.64.1798492170894;
        Mon, 28 Dec 2026 13:09:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 238/423] semodule: refuse a priority that is not a number from 1 to 999
Date: Mon, 28 Dec 2026 16:03:09 -0500
Message-ID: <20261228210648.3758819-238-stephen.smalley.work@gmail.com>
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

semodule takes the number that -X is given modulo 65536 and ignores
what follows the digits:

    semodule -X 65636 -i mymodule.cil

installs the module at priority 100, as -X -65436 does, and "4O0",
with a letter in the middle, is taken for 4.

The argument is converted by strtoul() and the result is cast to
uint16_t, without a look at where the conversion stopped, so the
check of the range in libsemanage sees a value that passes.  Refuse
an argument that is not a whole decimal number or does not fit:

    semodule: Invalid priority 65636 (needs to be between 1 and 999)

Fixes: 031ee84821a2 ("semodule: add priority, enabled, and extended listing")
Reference: ANT-2026-VL7KGNJZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  1 +
 policycoreutils/semodule/semodule.c           | 14 ++-
 .../tests/test_semodule_priority.sh           | 94 +++++++++++++++++++
 3 files changed, 108 insertions(+), 1 deletion(-)
 create mode 100755 policycoreutils/tests/test_semodule_priority.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 47358ea40a2e..f091fd88fe7d 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -26,6 +26,7 @@ test:
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_spec_file.sh
 	(cd semodule && $(MAKE) semodule)
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
+	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_priority.sh
 	(cd run_init && $(MAKE) open_init_pty)
 	sh ./tests/test_open_init_pty_eof.sh
 	(cd unsetfiles && $(MAKE) unsetfiles)
diff --git a/policycoreutils/semodule/semodule.c b/policycoreutils/semodule/semodule.c
index ac22f6016d71..d153cd11f9bd 100644
--- a/policycoreutils/semodule/semodule.c
+++ b/policycoreutils/semodule/semodule.c
@@ -817,7 +817,19 @@ cleanup_list:
 		}
 		case PRIORITY_M: {
 			char *endptr = NULL;
-			priority = (uint16_t)strtoul(mode_arg, &endptr, 10);
+			long val;
+
+			errno = 0;
+			val = strtol(mode_arg, &endptr, 10);
+			if (errno != 0 || endptr == mode_arg ||
+			    *endptr != '\0' || val < 0 || val > UINT16_MAX) {
+				fprintf(stderr,
+					"%s: Invalid priority %s (needs to be between 1 and 999)\n",
+					argv[0], mode_arg);
+				goto cleanup;
+			}
+
+			priority = (uint16_t)val;
 			priority_set = 1;
 
 			if ((result = semanage_set_default_priority(
diff --git a/policycoreutils/tests/test_semodule_priority.sh b/policycoreutils/tests/test_semodule_priority.sh
new file mode 100755
index 000000000000..90b3a6252060
--- /dev/null
+++ b/policycoreutils/tests/test_semodule_priority.sh
@@ -0,0 +1,94 @@
+#!/bin/sh
+#
+# semodule -X/--priority must only accept a decimal priority between 1 and
+# 999. Anything else has to fail with "Invalid priority" instead of being
+# truncated to a valid value and used for the operations that follow.
+#
+set -eu
+
+SEMODULE=${SEMODULE:-./semodule/semodule}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+# Private store: nothing is read from or written to the host configuration,
+# and the policy is neither loaded nor used to relabel anything.
+# System mkdir may link libselinux without the sanitizer runtime.
+LD_LIBRARY_PATH= mkdir -p "$tmp/root/etc/selinux" "$tmp/root/var/lib/selinux"
+cat > "$tmp/root/etc/selinux/semanage.conf" <<'CONF'
+module-store = direct
+[setfiles]
+path = /bin/true
+[end]
+[sefcontext_compile]
+path = /bin/true
+[end]
+CONF
+
+cat > "$tmp/prio.cil" <<'CIL'
+(handleunknown allow)
+(sid kernel)
+(sidorder (kernel))
+(sidcontext kernel (system_u system_r kernel_t ((s0) (s0))))
+(user system_u)
+(role system_r)
+(type kernel_t)
+(userrole system_u system_r)
+(roletype system_r kernel_t)
+(sensitivity s0)
+(sensitivityorder (s0))
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(class file (read))
+(classorder (file))
+(allow kernel_t kernel_t (file (read)))
+CIL
+
+run_semodule() {
+	"$SEMODULE" -p "$tmp/root" -s test -n "$@"
+}
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+# 65636 is 65536 + 100 and -65436 is 100 - 65536; the two 20 digit values
+# are 2^64 + 100 and 100 - 2^64. In 4O0 the middle character is a letter.
+for priority in 0 1000 65536 65636 -1 -65436 \
+		18446744073709551716 -18446744073709551516 \
+		4O0 200x 100,400 0x64 1e2 x ''; do
+	if run_semodule -X "$priority" -i "$tmp/prio.cil" \
+		> "$tmp/out" 2> "$tmp/err"; then
+		cat "$tmp/err" >&2
+		fail "-X '$priority' was accepted"
+	fi
+	if ! grep -q 'Invalid priority' "$tmp/err"; then
+		cat "$tmp/err" >&2
+		fail "-X '$priority' did not report an invalid priority"
+	fi
+	run_semodule -lfull > "$tmp/list"
+	if grep -q ' prio ' "$tmp/list"; then
+		cat "$tmp/list" >&2
+		fail "-X '$priority' installed a module"
+	fi
+done
+
+for priority in 1 400 999; do
+	if ! run_semodule -X "$priority" -i "$tmp/prio.cil" \
+		> "$tmp/out" 2> "$tmp/err"; then
+		cat "$tmp/err" >&2
+		fail "-X $priority was rejected"
+	fi
+	run_semodule -lfull > "$tmp/list"
+	if ! grep -q "^$(printf '%03d' "$priority") prio " "$tmp/list"; then
+		cat "$tmp/list" >&2
+		fail "-X $priority did not install at priority $priority"
+	fi
+done
+
+if [ "$(grep -c ' prio ' "$tmp/list")" -ne 3 ]; then
+	cat "$tmp/list" >&2
+	fail "expected exactly three installed copies"
+fi
+
+echo "semodule priority tests passed"
-- 
2.56.1

