Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742561;
	b=YHESXZQMFd/zWX2fHMmGAu5Fsi94dt/dlIJrqFClVCIYQbdKdwKz+sWz/yFUXysc4ql0
	 8g4PnNNHKhwdxj/d7wYmzCNiuJV+9/2btPEEOeunm66whJ8nqQtZU+sHPE4DmgM+DqctF
	 yq9r2dO/k0gcoDP0gf4IQlnX6RzSHvazumvuMQooEU3q0AdwrOkoiG+GwWgj3UOO0MZMW
	 eevuRJFzkS/nLDrpq4uxFMCna9MwSCI16cIW/yDkPuG8WbDuaSKOHB99g91q3UHod2Bfu
	 BXG7FmvrXADJs1nnwXmy1EXRlwrDJlT1bt1sYtL34VcMHzxr+0Zy1mvdseF0gEZxMww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4nWRImlsdiVcJjoPOB6EcH2X7y3+Tvntpv9tDrALXX0=;
	b=XvyVOy3vf9/MVL80o+yVjgsCQgIItN6kuqJLidyWTOQvJx6O87iZYqZfYCRwAXqP109D
	 yiOjk+jVvBiOX1vtVvWz636LwOnXaaHeZ+8rXGSvTjJgba0vXzEOhSv+ggYRiFiHGoZZs
	 AufHP6FyJDp1bRZFALcgsbUUE2HhrDRRvWWkyRfftxYhHxDI+3e1GZzxZcBkXvKchHjRk
	 u+wvnE/J3RBDfoyFc/a6Gm1PWotaAZzOTsYUkcPFuDP306eU9BHWIyEPUkU8Ix0NiyIkM
	 he5Rz0+Tf7CQ59n6hPwKNp5NNNWUH7ktD7ugzRk7qOawBXFYIFo6K072HYKYmM7CbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUrxw2d;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5A1606A686
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5A1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AsUrxw2d
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso861716385a.2
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742560; x=1799347360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nWRImlsdiVcJjoPOB6EcH2X7y3+Tvntpv9tDrALXX0=;
        b=AsUrxw2dSohuntA7bO4s23K9sho1eCHuBp0Cfqj0FFJd56tWi4avYuyWggQXo57bd3
         ZFajiIqG5vb1uMtk0RxngKmaNo1eyqlr1Kc9FgzDrr+Fz0MDNfqUlMO1Oa96PR/sKE2r
         JlCU2bC+rS1vNTK80xBCc76CCdy0hyCcQ80MSsGeoYdJf7oATU8atMBDVfBL4YThZx4c
         fuH5paQVMFN1kaROfhdNxWHl8bSsRZkwkUnlgSEplpf2kGhGVJ7+2dPEbRBoP/ueKnA/
         dw7+Ay85B0hSl8BOZ/eL1n0W/kAfXgvKeLd1Ozh/5beDzVy0oWYTzZAm4C+Q1MqjT3Bf
         SNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742560; x=1799347360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nWRImlsdiVcJjoPOB6EcH2X7y3+Tvntpv9tDrALXX0=;
        b=ZfYVAtrCm4v5ccI9rRX7qv+X/Jd/8b5rcMY8qM+X1b+Pw4ufe1/Rfku7MmGCCmeDUw
         ld9BknPyVXoEVn8XtVG5nyQ/9+551o9Bafbjs51m2P4gtA8Hsn3D/QtL5iYUXsP3I8iu
         xIaiTI9Tb9fnXFdQ7rPL/yxiPasor2yt4T6nuGxKyRi6Z+9Tvi3Cih2MuNFbf7hB0p12
         yzH61/spkCFG7CraTDrsO6t9nSzSvoaXtXB+wvRsuMCWfrM01UnIwNfaP4PrWyTWCEo3
         Z4Fq/gLkBO99nbYvGVGMVv5B2Fjw18AUBV+BsmSeBFJ4wmsQ6lx56HqF8qZu617ulmUR
         ldow==
X-Gm-Message-State: AB4q+uHD/Vu+cBaH5mTmyRiJgpwKsD1eCveFA5fqyxTjVY2W0LgQco/K
	L3Vt6HXts+402WZ2kx1qt9jU8D0phl1GPbV/2LF3wLgy5hRNOfzmiVtRKM9QpuRK
X-Gm-Gg: AZFdTZegAchysO5DnCkZEp0VW9lE/6xQBVahL6Ex5iD4fRIWow1njH9fyiyUf/bVC2h
	VPAPanBJTvp6qnHP97aMrOfSDLf5x55ySOWS9gPgY41Eb41URlBw8B4dsDn+AYXcBEd38KAQ6ca
	RCcfAmde/uzJay8+mhPBxuEVyM0MkQhhJc6u2uq1rEavQke06/3d6u7L9XwVvutGATqE6YL9b7O
	KsBOD8CEIilAJQl2vyFCtkaV6iU3BPdk0onsQ++sZuLOdKaBDPUQWIyApg4crNODdOsuASI9hkd
	cjdr6RHZ5P/TPpI12fo27rk5vpDJBQR3eXvEHiCfKhOBWB+MFBIimzOHY6unlOK/zxLlBCEFgND
	lDI4zXAdC7qVtuTVncS0SZuQ1u5gv6QQaZDMAYQ+cJxYCmWz8OUhajK6+B5D6ZjYJZ9mFDvNnYA
	qRoiJeL4yyXFX4fruKvNKD/lY6znmlWoVQiYozuTmYkJVyo5nSs9MlJWKly3LgkDXPfn37Apk3q
	b1dB/MAOUe977FrhkehButYMXdFuFt3UloImjmVIPD/x/J0Y85VW6thoiqiW/p48JjB1p82Apmz
	nmNzNtRdnlcSj4jUPSbxtq00Ifi+ayBvjw2zHHYGfHbMWoaCDrYRDGyrmyLrnMuackD080+JQgb
	z+ktIofkEBzDH2E6y6wAyv0IcKZNVkfmHEmIoHtE4lOWsw5EeakSQk9qVg8H3vEIoGbnPRQZD0W
	4ejZ1MnTmuBtFn6h7vRMEFrcpwBZEPVotpzEVUg0tgBsRvi61pztRMIVY6AYgjpeEWSvlQ
X-Received: by 2002:a05:620a:19a1:b0:94c:a1c3:b750 with SMTP id af79cd13be357-9562983e52bmr5561036885a.7.1798742560030;
        Thu, 31 Dec 2026 10:42:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 6/9] Makefile, ci: test the default flags of the components' Makefiles
Date: Thu, 31 Dec 2026 13:42:19 -0500
Message-ID: <20261231184223.539356-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
References: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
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

The top-level Makefile exports its own CFLAGS to the components, so a
build from the top level never uses the default flags that each
component's Makefile sets when the component is built by itself, as
from its own release tarball.  Every job of the test matrix builds from
the top level.  Those defaults differ: libsepol, libselinux and
libsemanage, for instance, add -fno-semantic-interposition, and
libselinux has a longer list of warnings that are errors.

Add COMPONENT_CFLAGS=1 to the top-level Makefile.  With it no CFLAGS are
set there, and the include directory of a DESTDIR is passed in CPPFLAGS,
so that each component falls back on its own flags.  Add a job for each
compiler that builds and tests with it.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .github/actions/build-userspace/action.yml |  6 +++++-
 .github/workflows/run_tests.yml            |  1 +
 Makefile                                   | 13 +++++++++++--
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/.github/actions/build-userspace/action.yml b/.github/actions/build-userspace/action.yml
index 4f0daac1cfb0..6499713d3890 100644
--- a/.github/actions/build-userspace/action.yml
+++ b/.github/actions/build-userspace/action.yml
@@ -12,7 +12,7 @@ inputs:
     description: Compiler to use (gcc or clang)
     required: true
   other:
-    description: Additional build variant (test-flags-override, test-debug, linker-bfd, linker-gold, sanitizers)
+    description: Additional build variant (test-flags-override, test-debug, component-flags, linker-bfd, linker-gold, sanitizers)
     required: false
     default: ''
 
@@ -98,6 +98,10 @@ runs:
         elif [ "${{ inputs.other }}" = "test-debug" ] ; then
             # Test that debug build works fine
             EXPLICIT_MAKE_VARS="DEBUG=1"
+        elif [ "${{ inputs.other }}" = "component-flags" ] ; then
+            # Test the default flags of each component's own Makefile, which
+            # the top-level Makefile otherwise replaces with its own
+            EXPLICIT_MAKE_VARS="COMPONENT_CFLAGS=1"
         elif [ "${{ inputs.other }}" = "sanitizers" ] ; then
             sanitizers='-fsanitize=address,undefined'
             EXPLICIT_MAKE_VARS="CFLAGS='-g -I$DESTDIR/usr/include $sanitizers' LDFLAGS='-L$DESTDIR/usr/lib $sanitizers' LDLIBS= CPPFLAGS= OPT_SUBDIRS="
diff --git a/.github/workflows/run_tests.yml b/.github/workflows/run_tests.yml
index 247c5b9815ab..ebe3f944cff2 100644
--- a/.github/workflows/run_tests.yml
+++ b/.github/workflows/run_tests.yml
@@ -13,6 +13,7 @@ jobs:
           - {python: '3.14', ruby: '3.3'}
           - {python: '3.14', ruby: '3.3', other: 'test-flags-override'}
           - {python: '3.14', ruby: '3.3', other: 'test-debug'}
+          - {python: '3.14', ruby: '3.3', other: 'component-flags'}
           - {python: '3.14', ruby: '3.3', other: 'linker-bfd'}
           # Test several Python versions with the latest Ruby version
           - {python: '3.13', ruby: '3.3'}
diff --git a/Makefile b/Makefile
index ae8586c691a6..501de07dd325 100644
--- a/Makefile
+++ b/Makefile
@@ -6,10 +6,13 @@ DISTCLEANSUBDIRS=libselinux libsemanage
 
 CLANG_FORMAT ?= clang-format
 
+# With COMPONENT_CFLAGS=1 no CFLAGS are set here, and each component is
+# built with the default flags of its own Makefile, as it is when it is
+# built by itself.
 ifeq ($(DEBUG),1)
 	export CFLAGS = -g3 -O0 -gdwarf-2 -fno-strict-aliasing -Wall -Wshadow -Werror
 	export LDFLAGS = -g
-else
+else ifneq ($(COMPONENT_CFLAGS),1)
 	export CFLAGS ?= -O2 -Werror -Wall -Wextra \
 		-Wfloat-equal \
 		-Wformat=2 \
@@ -37,9 +40,15 @@ ifneq ($(DESTDIR),)
 	LIBDIR ?= $(DESTDIR)$(PREFIX)/lib
 	LIBSEPOLA ?= $(LIBDIR)/libsepol.a
 
+# CFLAGS set here would replace those of the components
+ifeq ($(COMPONENT_CFLAGS),1)
+	CPPFLAGS += -I$(DESTDIR)$(PREFIX)/include
+	export CPPFLAGS
+else
 	CFLAGS += -I$(DESTDIR)$(PREFIX)/include
-	LDFLAGS += -L$(DESTDIR)$(PREFIX)/lib -L$(LIBDIR)
 	export CFLAGS
+endif
+	LDFLAGS += -L$(DESTDIR)$(PREFIX)/lib -L$(LIBDIR)
 	export LDFLAGS
 	export LIBSEPOLA
 endif
-- 
2.56.1

