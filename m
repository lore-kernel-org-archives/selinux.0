Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492126;
	b=c+cn6rz7LLpqlCDsRzkwIQNZQ7/2nFsLTjcy20g+O1x0qo8kMgD0uAEgkAM9bhkEOok1
	 MnAbBAgJt83lBEivuzEwNTo1vhNKh71CaHcc9T9IXCVh+4TuNsDuS4HrpEtATQor9g0F+
	 wGynRQSS8uM84ZEARLvcy/pvFVgwuh+XxZ3DJPkOeCyKmniTNR6IUrjyVVKFW+qPz6fgF
	 U3KcsdtiOd6E73QKfP280/ewl0/fycvZ0C6kEzEs4mX2AvjwA+x/iJQo1nLed+7uQJCRQ
	 wJsT5BL45FTGQcbIwANnAaD4V+EhhwM22HkyRajgyR9sPT9DUGTj7jFnoS1UOmmTczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=43od2SWB2hu79pm6g7nZBesSAaywR1sABAKaM2qefFU=;
	b=VSCDyn0VN1FAmGVMV0dnARugJ4v68QQNVQknlkGzS6MAgVmn9oA79MNRLul4JOf9wV0J
	 9ecpYxm0K/9FQDmzeiNitY0XQ4d0s5MIqyEd3gy/D1IPLPJRAsSBQKWgMyhtxdkt5y2Rh
	 BqDeG7iLP4B22/zu3ZdufjIhktFIk3/MlEmMtwSPnyKPqq2iUmuBYb5+B/jLbcAA1rhch
	 rJTx7ycAGgMf9tWwMxDzuRmYMcLYi/CyOYvgiFs0bDb7WHJs64YAJ0DciN6C1llLTKsLh
	 3+QvEkIXc8QFzy3rG/Xi52bVV49KRRPmo+feJrPIOPXfPfxGCaAgdNuDz+++3FIxTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuIRxoFN;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8AD606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8AD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuIRxoFN
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5607159eb85so69111671cf.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492125; x=1799096925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43od2SWB2hu79pm6g7nZBesSAaywR1sABAKaM2qefFU=;
        b=QuIRxoFNCHnWcaEsQpxhzFAooCD6Lglw0eaZ/H4SdaWm2+KXR6r305t21bsuzL6IHn
         BWYLVcVbIR7bp31F8KHsNxvMyI2TNGulQn5zxpNSULkbN6lX/5zAz7uelS6urYFPw8jQ
         Gb3y8RMe/Jy1UtoJr6uzLxP/2O22j5/AYjHmXeVGtOIT5u8LjwI8LvR0Id7WpIpnkgBg
         /yIRi4d0gBKTZiIF9lZfMK/95xXp/aW9l62H0ZiDIuj/gLxXoFg2kEX1cOrzWW8F6iR0
         DwthyH1zLp4mwIoZLYnP4KWuZdqnt9x0ouIgi0gL76IXOdZWgxNFcIL8dqQ6j7YXVT5R
         g07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492125; x=1799096925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=43od2SWB2hu79pm6g7nZBesSAaywR1sABAKaM2qefFU=;
        b=sco3PjfJpQ8WOngQTx2gF9Lde5IwMxUK8/9Ec8drA4Ebz6m77ZdKIF7dhx5LHPR3Wk
         NdabtH2bv7t0FQXnc8R55CUS3vt03ZloqiaZyqSZDbmuX54kOv3BDqkoOP9hrai7UwNG
         dSZpYRPBF8cgSnIPx0BS5KUt34csCcUaRHcRri2JlxI7IG1X55pMbW99QjCDmZz0W03d
         WxUoEz7RwxO2X1ro1HSaOUSjH8acUV03gibIFUGblkcQk5QNCFbXL25SNmJRhFrB9SbW
         zCcKgf40BEVtJH2drkjPhJV1C0Wi8GKF6nh2o9hBOCkKeCNtAF303itHAj9ob5nZOxXy
         jN3g==
X-Gm-Message-State: AB4q+uGwItc9lWXPsI046ayBti/HdKk/kWQaaRWry65gFhCta0cZbbm1
	wSYkwieli79OY07gcivb9tvc15V25gEvPsay3LddTjLN0GYjmF6uOGDUoilh9H4K
X-Gm-Gg: AZFdTZcYodBnQb3MUgzlV+TuTdYmE5GiEQpx+1TGMWFamx0UBC2ZLkAp0FshhCJEpwp
	SI/UkzeJICQahGHdgNMkNU1xzZ9yATLUh8/pf7ZkKSHGC6NLmu46jUDvp4/fPMaBTmhiqrZcuaV
	zmlN7xlBR4bsO3XJA6eNuRevk0a4oqih351As0tnYIJ5cTI5gocsU2Jg/uRSmtnByQh3rOAG+fx
	A3yANqfBcywpq+ngWEFH741/vPdNhT68fDFeGoAOlXLsryNDVx/KFG8ZW6v3gN/03CdVjB4BiFY
	3tN3kd+SRG13DuP67ri1Cn2s9kAHFS+CfNgKIjxebRqIpFNbh9h4n0k99WvhX5kyfq4trjNSXj/
	EJwpc/8MHwLbzCBM+bjpDcClXrdaPrvFEcZpSRZIMqFy5ymoUyW0LIIH/9Alh6hra1ITDk+L17/
	Ag43Fj6jsJYMXVO1/BXwz5x31SVzYtzCY2vCmPOF42AU46NMIZuJVuSGdLtq+vGnLAOAYGQXL89
	mWspu0RaZVOBqm5K6HthCyFXy/spOReZ6QfPoevyE91ZsoUcc7rQBq4wUPR6cNJXcalmhCK0lKn
	vnKC0CCkSjStR6+SSCw78wukzvZDAWDSoiGYfh7rS/orWlGxs93d5I0E7JT6wySC3UlNlala2vI
	qSS3FXRuxqQBcmqgfpZ0vN3NOyPJARDqf6JuIGMXxbDUNi+b1ukD7eH700W1UfIc70utnNRft3t
	wZrud8vQx23w1+RZO8md8EE6ugsYvRUMSAXidy1uOqDbznBjX9vSC0+aXJ5Ygw5JupDFXe
X-Received: by 2002:a05:620a:2587:b0:94e:9214:31e0 with SMTP id af79cd13be357-95627d1617emr3693820285a.4.1798492125435;
        Mon, 28 Dec 2026 13:08:45 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 160/423] semodule_package: refuse input whose size is not known
Date: Mon, 28 Dec 2026 16:01:51 -0500
Message-ID: <20261228210648.3758819-160-stephen.smalley.work@gmail.com>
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

semodule_package leaves out the file contexts that it is given through
a pipe:

    $ m4 demo.fc.in | semodule_package -o demo.pp -m demo.mod -f /dev/stdin

exits with status 0 and writes the package that it writes without -f.
The same goes for a FIFO and for a file of procfs, and for -s, -u and
-n.

file_to_data() maps the file with the size that fstat() reports.
Since commit 266c16ff535a ("policycoreutils: semodule_package: do not
fail with an empty fc file") a size of 0 is taken for an empty file,
which is not mapped.  A pipe has a size of 0 whatever it holds.

Where the size is 0, try to read one byte, and fail with a message if
there is one:

    semodule_package:  Failed to determine the size of /dev/stdin

Not changed: such input is not read; it has to come from a regular
file, as before.

Reference: ANT-2026-BLAV20TL
Fixes: 266c16ff535a ("policycoreutils: semodule_package: do not fail with an empty fc file")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 semodule-utils/Makefile                       |  1 +
 .../semodule_package/semodule_package.c       |  9 ++++
 .../tests/test_package_unsized_input.sh       | 52 +++++++++++++++++++
 3 files changed, 62 insertions(+)
 create mode 100644 semodule-utils/tests/test_package_unsized_input.sh

diff --git a/semodule-utils/Makefile b/semodule-utils/Makefile
index 4a902146081e..6e86de3a814d 100644
--- a/semodule-utils/Makefile
+++ b/semodule-utils/Makefile
@@ -7,3 +7,4 @@ all install relabel clean:
 
 test:
 	./tests/bad-data/run.sh
+	sh ./tests/test_package_unsized_input.sh
diff --git a/semodule-utils/semodule_package/semodule_package.c b/semodule-utils/semodule_package/semodule_package.c
index c2bc49fded13..c9ab2a33990b 100644
--- a/semodule-utils/semodule_package/semodule_package.c
+++ b/semodule-utils/semodule_package/semodule_package.c
@@ -50,6 +50,15 @@ static int file_to_data(const char *path, char **data, size_t *len,
 		goto err;
 	}
 	if (!sb.st_size) {
+		char c;
+
+		/* A pipe or procfs file reports size 0 yet can hold data. */
+		if (read(fd, &c, 1) != 0) {
+			fprintf(stderr,
+				"%s:  Failed to determine the size of %s\n",
+				progname, path);
+			goto err;
+		}
 		close(fd);
 		*len = 0;
 		return 0;
diff --git a/semodule-utils/tests/test_package_unsized_input.sh b/semodule-utils/tests/test_package_unsized_input.sh
new file mode 100644
index 000000000000..5875713e1d0a
--- /dev/null
+++ b/semodule-utils/tests/test_package_unsized_input.sh
@@ -0,0 +1,52 @@
+#!/bin/sh
+#
+# A pipe or a procfs file has an st_size of 0 whatever it contains.
+# semodule_package may treat such an input as empty only if it really is.
+#
+set -eu
+
+CHECKMODULE=${CHECKMODULE:-checkmodule}
+SEMODULE_PACKAGE=${SEMODULE_PACKAGE:-semodule_package}
+fixtures=$(dirname -- "$0")/bad-data/fixtures
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+# usage: package OPTION PATH
+package() {
+	rm -f "$tmp/out.pp"
+	"$SEMODULE_PACKAGE" -o "$tmp/out.pp" -m "$tmp/base.mod" "$1" "$2"
+}
+
+expect_refused() {
+	if package "$1" "$2" 2>"$tmp/err"; then
+		echo "FAIL: $1 $2: data dropped without an error" >&2
+		exit 1
+	fi
+	if [ -e "$tmp/out.pp" ] ||
+	   ! grep -q 'Failed to determine the size' "$tmp/err"; then
+		echo "FAIL: $1 $2: unexpected failure" >&2
+		cat "$tmp/err" >&2
+		exit 1
+	fi
+}
+
+expect_empty() {
+	package "$1" "$2"
+	cmp "$tmp/bare.pp" "$tmp/out.pp"
+}
+
+# a base module, since only base may carry the -s and -u sections
+"$CHECKMODULE" -o "$tmp/base.mod" "$fixtures/base/minimal_base.conf"
+"$SEMODULE_PACKAGE" -o "$tmp/bare.pp" -m "$tmp/base.mod"
+: > "$tmp/empty"
+
+for opt in -f -s -u -n; do
+	echo data | expect_refused "$opt" /dev/stdin
+	expect_refused "$opt" /proc/self/status
+
+	: | expect_empty "$opt" /dev/stdin
+	expect_empty "$opt" /dev/null
+	expect_empty "$opt" "$tmp/empty"
+done
+
+echo "semodule_package unsized input tests passed"
-- 
2.56.1

