Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492125;
	b=We3J/G0v/DDphAprieTav4lD8oad9oWq5aUKHJ8QGN3sIMTAMnfAKgdYXyvVe9eYCeGf
	 OBAmEdRnxuW5oYv1mXDMn4kJlOorhonrYiYzF8Lm3W0eUn6KGcMQTElHoVFQpYvJLF+pN
	 duynOXWxICzjeHq1esN71C0cV8trxGOAj8rWZ04aPMeLax5MrGmE3hDi8//sk2yQ5NURY
	 TOppM/Utb0FrAFUwNBsDYvWP3lj/o1DwBue4I4mvqc10lqqDnAS+QkhWPXmrUZrTyxm6S
	 eEaZVrVOAE5Xu/i8KL+5Wxz0s5paiq09SGJshxg+wLfOwzJsvZUsAJf6CUOeIRFq+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsF5DWM182nyo9TGnpZNhYAvkDn3GXkxtTmNCVfVeIQ=;
	b=mjpEoSYqmg5q+GnRHeqJ6XzW8DyAOQ69PNr5LeD/bMxBA0Sk+jWE9wmNB3eYMjcry5SU
	 LR+hW77ZWGfY0pgBYZjHUW5sXVpijLDIbJM3/ex8cyiUAr4fVrM1YHx8v6BW+T5KMhKO+
	 4g/PwN2wdJk4Q66I8ZE6MJA42I+tL/Kv7YkMi1QxoGcglxUv0yCqYqLI5wkdbGBOvWLos
	 bxH9bMZshxFxP9DbdI+Ab8p23RcJ0OZ7xEHJWrCVgDZG0ot9e6NAubPlwkNmo/W0Qn5G1
	 cnvgN6bhlUTGdv0dLjNW/QivFBtSllQaJ8gVX+mJznYzC+7ZdHSWXCrUHRn8qiuNeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwMOvKze;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE4C606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE4C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwMOvKze
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952a565e2b2so395814485a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492124; x=1799096924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsF5DWM182nyo9TGnpZNhYAvkDn3GXkxtTmNCVfVeIQ=;
        b=GwMOvKzeqGbdAQJe13HH+M/asi+Z6zSJRkdeIu7PcnUW/4SYPh88322oL5+khj6gT3
         rENTJ7OEoH8qToKjg4nyZ5RYnt+GuBBkQoKnK/Yb0lFWlCsHuZZmw5fMlNFrz9sy2xPm
         /09Yu+hHSpW3bDBl+UqJTid3quIJcOKvb1BJr3nKZfQ0qtvBoLVTiQ0/zS7bnLEEIPUT
         zZ5bfsjwMLS1WW/xLnZOqkoNm67/GbCaq2KrXLPdvc1YQ44CEXq+eQAjGWVZsfHnW1+W
         UYyCLH+fu1kjOERADqo3kFk7b3p73DNDb/nzHIrLcvUZdB8c6Jky7QMkQ1FRjpfHCccu
         MjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492124; x=1799096924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsF5DWM182nyo9TGnpZNhYAvkDn3GXkxtTmNCVfVeIQ=;
        b=RdbinuI6hYJb5FI/vzZ8QoWY8773Xl0lH24BFFvqp0kH+wcOiRe/xhfi0hQ6dXK1FN
         fzjmxl++C7heQbFT6mU33NxS9QMEI/TbJdQve4HDgG0ypVQ3waGcs67e5Wzlu0vvG6Jd
         hMsn4X4vD6+UFNKu/d8HvruXy+L640K8bKncpvvdnvw7ffTeyG+i18t4Mhb8SB726m9e
         IPUY2miD8OAh5lLMaxL3l2lKf43NB4YwW3JRPUcf5Aw+wvykHMBf3JMofmaILtqRwlrv
         TfLkgwVmz4JX26VDH2tdYX3i8I05y+h/KcjTg8bDFq0W1uyudMFUBdNxo1TPydz3mXqu
         lJ0Q==
X-Gm-Message-State: AB4q+uGxy1i+E0CBw5sP0NlLUAr4TIWXpRyu1TqBM3Yo9TWgF1RHDbT2
	q0NlPYeQmDfQ5WJcXw/d2KjjE2S5ztCy1eoZ1JluPIORI0UzPSfOleELfDixD95M
X-Gm-Gg: AZFdTZdctSBB+fMxLAKhFkI7M/jY1zXzOIhIi7PiG9SZFwRsZKv5poeFIaa/U6RPSYa
	UXC52nWdBLxjg6CRWoGLK0tqJcHBc6xFsXzanY9332wqMNj1hx/5ncDokOOf/F4t1RyKgZLp2Nw
	6jUjoDBc1I5O+YAUITWiJyRj8dxGPY1pqtG5sv3MYq7WX0kL2Ul2q6MgN2KWREiERyp2s3RdcjH
	nX4dnZdD9uXo56kycEb/0QsBdMsRciyvvPHMBPRE23Pb04X0L1ZLgH6jNwCngRMvAyFpWXhXULi
	dZLd/TgRJHXpaBh3TEFGAifHjcIQit/nxGSYHYPWDaO92YjDUce3wIzF7u9hI3z9HG4mdHQcM7C
	tEhTaEeuq+sQw6ScQuWJNWEgIYljzX9FpHOTxna9YIXMrmmXObLLMKQaFV0Qz/WSRISOxHBG0Pb
	gP8Lq8PMUxJjVRAJveT5vgELeCn+t8BczU6ktN2J/9eqwdtf8jqXKX+R9Pj3o9uIZYtDAY5P98L
	dln92fZ0daWutkLmZeasu632szzcEOKkNN61Tm3vOvHGxmbpgCk73MQT96KAjDXa1mhELPZ9oVz
	1c2v4x7A/9Y8frHk2uERHqYEDjQ5ZMVwISiXraGCIdTiwGbRqdaRG7ny4rlkiNrR9AX7C5LLb8b
	s2Pfl6kZg8KOc31OXXh61z2fPAPWh+x3T/1l9fRJC5uqMi73J/iicWqguo07HjydO+9wQxLLtOz
	pWroq4c5u8Wl8WI66DuDE9Vkq4YWpK8ynzc9EC8aYXWevqsiR4z7u9S4eHCEQ8mwiEPAX4
X-Received: by 2002:a05:620a:aa02:b0:94c:91de:9070 with SMTP id af79cd13be357-9562d93af9amr3013645385a.43.1798492124366;
        Mon, 28 Dec 2026 13:08:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 158/423] policycoreutils: do not compile DESTDIR into the locale directory
Date: Mon, 28 Dec 2026 16:01:49 -0500
Message-ID: <20261228210648.3758819-158-stephen.smalley.work@gmail.com>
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

newrole, run_init and load_policy pass a directory that is fixed at
build time to bindtextdomain().  Its default is taken from DESTDIR:

    $ make DESTDIR=/tmp/stage install
    $ strings /tmp/stage/usr/bin/newrole | grep share/locale
    /tmp/stage/usr/share/locale

so a program that was built for a staged install looks for its
message catalogs in the staging directory when it runs on the target
system, and not where po/Makefile puts them below the prefix.

DESTDIR only names where an install is staged.  Leave it out of
LOCALEDIR.

Fixes: 6b901a4fb80c ("policycoreutils: build: follow standard semantics for DESTDIR and PREFIX")
Reference: ANT-2026-B8A0ADKT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                |  1 +
 policycoreutils/load_policy/Makefile    |  2 +-
 policycoreutils/newrole/Makefile        |  2 +-
 policycoreutils/run_init/Makefile       |  2 +-
 policycoreutils/tests/test_localedir.sh | 31 +++++++++++++++++++++++++
 5 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100755 policycoreutils/tests/test_localedir.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 5aafbfeae707..acbbe825172f 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -28,3 +28,4 @@ test:
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
 	(cd unsetfiles && $(MAKE) unsetfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(PYTHON) ./tests/test_unsetfiles_swap.py
+	MAKE="$(MAKE)" sh ./tests/test_localedir.sh
diff --git a/policycoreutils/load_policy/Makefile b/policycoreutils/load_policy/Makefile
index 7754cadcc254..489e649c6124 100644
--- a/policycoreutils/load_policy/Makefile
+++ b/policycoreutils/load_policy/Makefile
@@ -3,7 +3,7 @@ LINGUAS ?=
 PREFIX ?= /usr
 SBINDIR ?= $(PREFIX)/sbin
 MANDIR ?= $(PREFIX)/share/man
-LOCALEDIR ?= $(DESTDIR)$(PREFIX)/share/locale
+LOCALEDIR ?= $(PREFIX)/share/locale
 
 CFLAGS ?= -Werror -Wall -W
 override CFLAGS += $(LDFLAGS) -I../../libselinux/include -L../../libselinux/src -DUSE_NLS -DLOCALEDIR="\"$(LOCALEDIR)\"" -DPACKAGE="\"policycoreutils\""
diff --git a/policycoreutils/newrole/Makefile b/policycoreutils/newrole/Makefile
index e655d21c2b3b..54574acb4899 100644
--- a/policycoreutils/newrole/Makefile
+++ b/policycoreutils/newrole/Makefile
@@ -4,7 +4,7 @@ PREFIX ?= /usr
 BINDIR ?= $(PREFIX)/bin
 MANDIR ?= $(PREFIX)/share/man
 ETCDIR ?= /etc
-LOCALEDIR = $(DESTDIR)$(PREFIX)/share/locale
+LOCALEDIR = $(PREFIX)/share/locale
 INCLUDEDIR ?= $(PREFIX)/include
 PAMH ?= $(shell test -f $(INCLUDEDIR)/security/pam_appl.h && echo y)
 AUDITH ?= $(shell test -f $(INCLUDEDIR)/libaudit.h && echo y)
diff --git a/policycoreutils/run_init/Makefile b/policycoreutils/run_init/Makefile
index 0e904dba2f14..292f2bb02513 100644
--- a/policycoreutils/run_init/Makefile
+++ b/policycoreutils/run_init/Makefile
@@ -5,7 +5,7 @@ PREFIX ?= /usr
 SBINDIR ?= $(PREFIX)/sbin
 MANDIR ?= $(PREFIX)/share/man
 ETCDIR ?= /etc
-LOCALEDIR ?= $(DESTDIR)$(PREFIX)/share/locale
+LOCALEDIR ?= $(PREFIX)/share/locale
 PAMH ?= $(shell test -f /usr/include/security/pam_appl.h && echo y)
 AUDITH ?= $(shell test -f /usr/include/libaudit.h && echo y)
 
diff --git a/policycoreutils/tests/test_localedir.sh b/policycoreutils/tests/test_localedir.sh
new file mode 100755
index 000000000000..4979484c13b4
--- /dev/null
+++ b/policycoreutils/tests/test_localedir.sh
@@ -0,0 +1,31 @@
+#!/bin/sh
+set -eu
+
+# newrole, run_init and load_policy hand a directory that is fixed at compile
+# time to bindtextdomain(), and the messages looked up there are used as
+# printf formats. DESTDIR only names the place a staged install is copied
+# to; it must not end up in that directory, or the installed programs look
+# for their message catalogs in a path that need not exist, nor be owned by
+# root, on the system they finally run on.
+
+MAKE=${MAKE:-make}
+basedir=$(dirname -- "$0")/..
+stage=/nonexistent/stage
+
+count=0
+for prog in newrole run_init load_policy; do
+    # Dry run: print the compiler commands, build nothing.
+    cmds=$($MAKE -n -B -C "$basedir/$prog" DESTDIR="$stage" all)
+    dirs=$(printf '%s\n' "$cmds" |
+        sed -n 's/.*-DLOCALEDIR="\\"\([^"\\]*\)\\"".*/\1/p' | sort -u)
+    case $dirs in
+        '')
+            echo "$prog: no LOCALEDIR in the compiler flags" >&2
+            exit 1 ;;
+        *"$stage"*)
+            echo "$prog: LOCALEDIR depends on DESTDIR: $dirs" >&2
+            exit 1 ;;
+    esac
+    count=$((count + 1))
+done
+printf 'PASS %s compiled-in LOCALEDIR cases\n' "$count"
-- 
2.56.1

