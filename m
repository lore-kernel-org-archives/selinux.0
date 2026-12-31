Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742562;
	b=DNGROEeurtzCTSMcbXB7UOFh/BKy2Vew70qrAl9Ys8HvzRITT60Fi3G0gBab0uEx5hzb
	 ueyFOWOb/CxSH3wskiIwF/p4lnsez8AgfngMuvhDY6tnbfEJ7oUPLS5COyXBoNWO63eKO
	 fDe5aqDDrxsEDqe8Sczdq4N8MuLUZmHORH497CepLaRaO5OmHBeG0+fXplvgGB6ZLyJ02
	 eXpTA4wGYEIGDDXpSIBlgy8lrV5TA2L+LD5MyIm7/Qa0p1PNBFCH5MDoMAY0j2bBhKLDt
	 Kef4EGw0ZJwub18ReSnf71NA5V1oObgnWUzn/DZP3IHkKxH+J1D8nWnRpiL6O/zqd9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YlF6BkLFfdE3ouf0gurBdhioRwfqeQ+rGdq/gSLYe2g=;
	b=pUUsCxNnOKX4gQcHMyTNBc0bSqtB9EjKp+lS5hayPkw0XXdy2T8F1dG43goWMlLkhLqa
	 HN7bGkv59S/49b2EPBJq+kkaKZ2QG2D3Cz63SzkuK42x3D+buz+JKuYacZh28BtiZoihY
	 8lrln621CGkKuDf6E1ZDSQE73l6up1imnDqD2IEnMvZza4AiV8NWEjBkD91952SzM7sJX
	 pV0Hs6vRXmTA8Ufzxwn3cN9mszE5l4sYZ6mJWh3r5MxB2WTHnybVoGCqoAI92V3njnKhR
	 rDY6Ekzb8SwlL0AQAgGrP/LClP4q2EKAZMK42TVC2AueQ6ieU5Ww+UtF2Srg7jDyawQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGSRjgaB;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98851606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98851606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oGSRjgaB
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952968a0784so885900085a.1
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742560; x=1799347360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlF6BkLFfdE3ouf0gurBdhioRwfqeQ+rGdq/gSLYe2g=;
        b=oGSRjgaB7hmiHkOfhF0+CQvt95j9syK7qb6C+Yp37xnmcyEI2BkE8fVMGpm3zp2LgA
         Rw5Y4bD3OCddIbn94aCrkH+qhKXiBpfpZ3bia8F2TvCWUvnBSLFluOCun9KM7JaOhoai
         XLO8qPmecnMgetvy1ws0aKpYPqFI7KzeJPCNK4Ho21Syp5S8vncQVu1LyQwAzqQ7bfh9
         XYDkklEvMdc4qpaDHxTXkO9wCHNdP/eBVTXUCYJdgAuxJUyQBnFThfckHD8HryFZYCDN
         RUcW6zXMD2SthpMjmsc49A0DNNqMW+xz64cfijY3zQ3SxJgeANSKeHZD5DJF793ZUNzk
         I2DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742560; x=1799347360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlF6BkLFfdE3ouf0gurBdhioRwfqeQ+rGdq/gSLYe2g=;
        b=Bj2ZZ4j0NlyUgrajdjWMm69HTbxHcF6nr01tdCX7NYb2ZrVpTGTf6EdiNGDLPuNZRS
         WCDzKSmVP35lJI/UhIVo1vzCtMGx2hR8L3XowAzFqAmjuJnrxg2wtA9xIhs5OzzT6hbq
         /03KtbSyGWSJIu22Nnlb+RnSTX9LMv9YCxBzXGD3eWGcuI4qjUY5XpRGBq1MgapSrmHI
         jFeytJs8wrdgrG+fb6aRAW6Xg8IyW+UMVuDMwXaiqSww47lykzvgdQM/KSZKHpXgDLYM
         xh9CPpGkXNEmTz+GdT9jbO++zSfMA7W1gQGfFPvRxTMF3aE86w7k9Ifdfhu6iDFwrCSi
         0uKg==
X-Gm-Message-State: AB4q+uEqbkTzEvbCPNpV3GwIQFOP451QIgytfp1DuX2JwMGUiuBxmwNw
	gxTLN0jvdz5/lXVqYWAUAAZfinkbr302dvqNef+AwA5gZe5J60NckliopjlFe/yE
X-Gm-Gg: AZFdTZeRgf8lcG6PkO5wCMgkbdkeHpw9SBruelwGy035nqCkRgLXkv4Ook1+zucW1Hy
	yqUwOqlxxr56izp79uvgqSMF/F7hWtU0VFSowqCXnE0pFNNx5C2LF0cB6jHXJ3h3qM2s+5N5oJP
	ccb2xV3le7YDRXCaNwOez++pG+KTGQSx93Z6Z06E+HU5hJW3l/5A7AHAh9CiCaIKszjnqtos5fY
	T6tnnCN1H6No6tClnBZ9kTJE3L6i82olhgOA3AMPIh2HNrZTgMsLqewaaQP3IzF4tWGVFqi5xTO
	9eK9zEpqtWTHIo/ZaFcNT8Y0hFFaDai63F4gpIxJDKYhTEtFO2506g1oTqXPKRC6kWtWLT1UVKo
	avJpRSzctX7kDRGVGx1gzVg+huj+qtUB935ojJUed//JTtDHK9pEwxnqR/Q6vSnsAghcp8r3DtC
	Jpxv5yrdK3ihpK9MWrOW5FyQFc224/L6U1sBAXM+wfURmbJUmqGT8ADP5zR1XArDLhqxgZbiONI
	imkLtf1yZuAICgiCkl2IkoylAfmn3S8pKjmm73X160XrBzStWPFtUSuqAtYUJohnmjvq9yBoMwK
	TGJbwG1H8m9rhZeKhsYVaaeg2fGirbtREUU/LfKntS9UK9o4dzJ8rLkH5JP32GbIZtA5MqSyVej
	uiMQoz7sF7Aqxs5vu4TgyBEIjDHo2iZnsjebFQcDGIKBmff/c+OdYOB8aSbg8BvCOVNqB//kGDX
	iSUTdItUh8Vc+n9TAipTwqwS7pQ2FJ3QOvh1YaXZTQUnQ2fByS7TEh2V0BaJaeap+bbLyqbormT
	gCLX0bkCvEE/xTvMg==
X-Received: by 2002:a05:620a:4514:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9562c2ecc02mr5410880985a.26.1798742560643;
        Thu, 31 Dec 2026 10:42:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 7/9] ci: add a build with link time optimization
Date: Thu, 31 Dec 2026 13:42:20 -0500
Message-ID: <20261231184223.539356-7-stephen.smalley.work@gmail.com>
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

Distributions build with link time optimization: the build flags of
Fedora have -flto=auto -ffat-lto-objects.  No job of the test matrix
does, so nothing shows a test that only works without it.  Tests that
rely on the linker's --wrap are of that kind, and the tests of
libsepol, libselinux and libsemanage leave them out of such a build.

Add a job that builds and tests the tree with gcc and
-O2 -flto=auto -ffat-lto-objects.  It has no -Werror: with link time
optimization gcc 16 warns that rcontext in getprocattrcon() of
libselinux may be used uninitialized, which it is not.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .github/actions/build-userspace/action.yml | 5 ++++-
 .github/workflows/run_tests.yml            | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/.github/actions/build-userspace/action.yml b/.github/actions/build-userspace/action.yml
index 6499713d3890..5211a89168f5 100644
--- a/.github/actions/build-userspace/action.yml
+++ b/.github/actions/build-userspace/action.yml
@@ -12,7 +12,7 @@ inputs:
     description: Compiler to use (gcc or clang)
     required: true
   other:
-    description: Additional build variant (test-flags-override, test-debug, component-flags, linker-bfd, linker-gold, sanitizers)
+    description: Additional build variant (test-flags-override, test-debug, component-flags, lto, linker-bfd, linker-gold, sanitizers)
     required: false
     default: ''
 
@@ -102,6 +102,9 @@ runs:
             # Test the default flags of each component's own Makefile, which
             # the top-level Makefile otherwise replaces with its own
             EXPLICIT_MAKE_VARS="COMPONENT_CFLAGS=1"
+        elif [ "${{ inputs.other }}" = "lto" ] ; then
+            # Test that a build with link time optimization works fine
+            EXPLICIT_MAKE_VARS="CFLAGS='-O2 -flto=auto -ffat-lto-objects -I$DESTDIR/usr/include' LDFLAGS='-flto=auto -L$DESTDIR/usr/lib'"
         elif [ "${{ inputs.other }}" = "sanitizers" ] ; then
             sanitizers='-fsanitize=address,undefined'
             EXPLICIT_MAKE_VARS="CFLAGS='-g -I$DESTDIR/usr/include $sanitizers' LDFLAGS='-L$DESTDIR/usr/lib $sanitizers' LDLIBS= CPPFLAGS= OPT_SUBDIRS="
diff --git a/.github/workflows/run_tests.yml b/.github/workflows/run_tests.yml
index ebe3f944cff2..7441afef28ad 100644
--- a/.github/workflows/run_tests.yml
+++ b/.github/workflows/run_tests.yml
@@ -26,6 +26,8 @@ jobs:
         include:
           - compiler: gcc
             python-ruby-version: {python: '3.14', ruby: '3.3', other: 'sanitizers'}
+          - compiler: gcc
+            python-ruby-version: {python: '3.14', ruby: '3.3', other: 'lto'}
           - compiler: gcc
             python-ruby-version: {python: 'pypy-3.11', ruby: '3.3'}
 
-- 
2.56.1

