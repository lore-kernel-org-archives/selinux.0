Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830165;
	b=a1nVCy2j70KjdPund0xX1YlGQBWqOFJ4mo/qBE4FP18LDcHeumaBdGi2HJIrw1agyKQV
	 PC4ynJGd6dXxZi8JSOdK+Y5Kk3ogpyAiFDIacu1lPqshALFmKCxdrFGTcgM9a15LO5FMZ
	 JW8R50sQQbo9cMNTurlLsJmKlwoukDax1ltT+OK3OfMvLIlskROJMT+aYtxoGvJG5Mot5
	 KkSiBE+RW9glzQVABq4AGr3PpqGJGa/DPhDwSCEgw0oW+Amq2QdlYjRjrNQmjpNFUgO45
	 /8qpCrkCKCYjpT1yw1gqg67r6D3ePMS9jxNciT8YhhcV3x0+av6wDqF9SKy7cPRY3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
	b=i7Es4lbw88jYO+K1U+WNv9zkcPZv/xEH3Z1K0oO3nqwe5FCXyt73+z3mtw6cCQn4bkwQ
	 XQ5QjcywPN8USivUYVurAzom3eyck5AuN3eRvSQkzl/btB3E+zbWwujUjKRhBo3t6BKV6
	 MmFbnah5kmkNwqIwuVq9YCkX1Kgwfypkj+0qKZXj8j2mLVa1VMY8zyiKGNX+Z+UJYnn+0
	 YJHikf8cZXDS9YTla6ptOB359WxUkR7sDAHVzZZy0ERAzMSssUfbW3GvoiM9F9UWE6VIk
	 bl4O/AA3EnBus6lCIj1+jpze9qePmYO9XTFndJEo7y18y2X4GZJegH/ulPK3dAzJBfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nL1Ppvs3;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA286606A336
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA286606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nL1Ppvs3
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c48582654so10258641cf.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830162; x=1797434962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
        b=nL1Ppvs3TPwQnXte8hgHL6oJY2PN/2vI2EboxGfgkgfVvugVNbJ8m9c35ZXNT8gLBZ
         XLoWUFKgENqFDs1cqEsDc/UMwuuYNKj6QRUazEyalvuyiabfmaj9y8hJ8opZ8euHO4/M
         NHOdKJ1l99jm/v24SK72NuDXRES0o14TQ/EmO3KuRPkXcrY9Fzjy8035YysG7+9iIZDc
         aYhFlsztOLpwQzkfw7yvgfUjFToDLKiCk6HZrLDUvt9AulcldKe41cr+Gq9/hmQM97hq
         yf6BU+RVhspsWXnsU9R2PdbyCXSLZgERshz/5DlnmZjbJCf9jo9E4relPvOnCZQBLOVM
         TXXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830162; x=1797434962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
        b=SsRuPn/Md8lqDmBk6sOdo7iKWEmSPOdaNybdQmYUM2puYmwaeEod3njnS0SSsmjSxE
         twraD85w9bKqUS/JOnZBhU7O7TXYfeVuQDubtzm6rcEkr4dgTppDesGZa4h92kY8MfAi
         U5cnra6jM3jgdBManH2JuXbOEW2cSbWATQ7gZRQIOIXMwHWicOQlewDuPRbokG6iZUkN
         a71TPGb/fA1WbXDgCA2+imQETLu3U2b8IHFo3QBULxgWpOh/y2wejw0rjnF1X3Com+dN
         W/1OGE3dRnYT+MoUqGQcNDXS7k0KcM9Jvg0Nxnx9wd9tTM8peuXopLAF/w7io18R87mU
         rBNA==
X-Gm-Message-State: AB4q+uGM7QroUZG1U7hjX0tzi1cb8ys+LiqTAYOCDZlqfS2yQ1EwNKZ/
	Fxo6o3zYrcikEk4jwfwg2rO9AzYHdzjTWra1hAvpSkwbpnWxxBWCUCbRRuqHmYbn
X-Gm-Gg: AZFdTZco7VFZxGXZMNL+BhH/QI2wLE3QhyKdlb5ZO31IDidIDWaC8E81blrqn0ceaRa
	hx+jNuEhbQilJRC11F5q03buoTvZyfJNJHT41tbUo/DQ9XdHrGJZlTXhw3+1C/LBrGSxXD8c4B4
	EZLdFrR66WuqimuszDd90GMCzB4psPbgyEHAzvx/0mb8lgOwWuPkpJXJrLW/QiheZwH/wG1EeD7
	kDKgq4GXf6DmkU9dRe6KwX8o1aeGXhd+ZaDmeFgdvDqUjDF23H58i4Gd3nWaK1ENfCXLy9rkxjW
	7XNawPh+RgdArREu2EfxGjfW0OEep0IzvYmfpuwDfKcsO634ilQXe1z3X6EfAAePFJrg0gV/qil
	j7+t3BJa4Im6WBMiDG7sjkc834+DBViGhGbqlmmpqFcGcXgiaBhV+Xt6OpyVLSmc26lZo1QLIgf
	0168NlPyg4ca8lTYaY7Uh2fMrVBJmz7UboLoqyl4A9CBIhO1lrvOf4buktuEoHmYEh+fgG0luty
	XbNUb3gGQuVKUkbrw+GtShvB4lulCA+pO9NXEht4hVyh3Khg+J+1a7nPqnUKkUWv8EMFx7aPSXU
	uDejQyjmLqhH7NPTwYe63X2zkPlHcAvsWtHuqQbq+aU8Ds0HHtwm+BrazhJkBLhjQG5tLNVRL0S
	FCx2yYDuJhz95zT1b3G1ztqeGfsa2mXhGmxZRDVVR9VFV05Hdam08Efst/GPb2wO+FGtJO/w8fY
	gXheS4AwTMJ8ZkMotDtDOJBEDZ8v0x/8AjRR7wRQuSphHIlLw=
X-Received: by 2002:ac8:5e4a:0:b0:542:d089:7b11 with SMTP id d75a77b69052e-55e7da82a33mr39223021cf.77.1796830160327;
        Wed, 09 Dec 2026 07:29:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 10/11] python/chcat: pass "--" to chcon before the file names so a name starting with '-' is labelled as a file, not parsed as a chcon option
Date: Wed,  9 Dec 2026 10:28:48 -0500
Message-ID: <20261209152850.17653-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-IYEBOVSY
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/chcat/chcat | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/python/chcat/chcat b/python/chcat/chcat
index 5a9e94fb..27d8e63e 100755
--- a/python/chcat/chcat
+++ b/python/chcat/chcat
@@ -136,7 +136,7 @@ def chcat_add(orig, newcat, objects, login_ind):
         else:
             cat_string = cat
 
-        cmd = ["chcon", "-l", "%s:%s" % (sensitivity, cat_string), f]
+        cmd = ["chcon", "-l", "%s:%s" % (sensitivity, cat_string), "--", f]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
@@ -225,7 +225,7 @@ def chcat_remove(orig, newcat, objects, login_ind):
         else:
             new_serange = '%s:%s' % (sensitivity, cat)
 
-        cmd = ["chcon", "-l", new_serange, f]
+        cmd = ["chcon", "-l", new_serange, "--", f]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
@@ -273,7 +273,7 @@ def chcat_replace(newcat, objects, login_ind):
         for cat in newcat[2:]:
             new_serange = '%s,%s' % (new_serange, cat)
 
-    cmd = ["chcon", "-l", new_serange] + objects
+    cmd = ["chcon", "-l", new_serange, "--"] + objects
     try:
         subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
     except subprocess.CalledProcessError:
-- 
2.56.1

