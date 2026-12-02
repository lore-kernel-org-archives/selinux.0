Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217980;
	b=D/UKY6wZvwkJG7nilZ/fTOLgjclyYqV8+PvuKkT4BmBPxnj/s8bCYl3XeXHEEUwHwQqN
	 aw4KxauxAjwMCqKBhrqPOfIkdrIRmuf2FBJMrPJsQWkoUoUw+Ls+I1KoJHhHYszCtravz
	 CuS4wdCmoToXOj0WZEvEWQ7R3ta8RFYrAbfRTLHMchD1GBkjHP76rKcwbn9JHg838JMtw
	 Iamrb3psYQWyx2xYLyLKl0N3OAgAadZdP1+tXYBZXxUkqhhANi6WplMuD/7QNRih1pnVv
	 HZeCIJvvNmAip+3ZhwMLkiL65+BLbknXoJfVBS/vu3xioDyoGuLfzLAthrZhF9+V4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLnRSQ3iz4I/Jt8mX5c4hlNMQQAnjaWX0dUk1HJFbPs=;
	b=qTSC+rtrNcX+7UbVM9KWEejAqtxtjaIQiws1EELntl+3Mi65GFlZnBx+trbXTD8q2Jsn
	 xIib3x7y+EI46LyHw7f53h8IABBsIrhxvSb25hOOWbPS2oH805K+BUNnmHgAVkMFOUCQT
	 CThww1uklcfZB9s8DuoHcBKZRWwBaJoOw5dw1QcyNUl1QvD43ay2x/RYnPg/LUs0T43BJ
	 BGa9DTulorA+boKiuay9ALAedDlIAbQF+GfNAtsvEdLckWp0ZBzyKK2L0x8/PciFW6cS4
	 8u2UR3DorZjloMZ/p6dETKLNuXXLF+Cz1KgMwzpNVmydJAxpumZuC4FXIGJVMLnC7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aomPeFNt;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB5D606A327
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 13:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aomPeFNt
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94965745d92so1275355485a.2
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 05:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217979; x=1796822779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLnRSQ3iz4I/Jt8mX5c4hlNMQQAnjaWX0dUk1HJFbPs=;
        b=aomPeFNtWhmr1a9eBwQAmwru4eKw/67PmrwFdepOsLF1OO82MX7N5F37fRIFhYV0L0
         cJQmO7IjeWYBR2Pbt0QDOewiclQrFeeFuAwj/qR+gUSTe8KRC2DYN3PdWx4svtywQMIS
         2ywbz+Y53e771wt+Ntx9pBFc5jfe5/V8JO+n5VwzcAFmQTmJuxIYZN9aUO77pjdRBl6T
         T/TEZEqYuAK9UwC7aoI6f9RbLY+ga/HXzUzGJFugnnXuy+ikMBY/4uBNVgQ0KzVvfQmA
         rD1tAlZyyxfNIHstYMZsTssZbG+eDyASxSFLwa1ntGazflUxy55pQIrLdiz0qAww50xa
         QrLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217979; x=1796822779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLnRSQ3iz4I/Jt8mX5c4hlNMQQAnjaWX0dUk1HJFbPs=;
        b=wKkUifdWYM+WWeVTLo7RXYQNnwIVZGa2vne7DOP8aCGs5/Yr+11YSGZ1e1Q1aiHGbP
         fAnB6sLgSVblzVTVuOSMkbrTeuHiG6c7CRZVXRYPOx/yTZQeAC3C0hWzv872P8bAP2JC
         /T5H1SLR3zBH914lvYE7Im1sWn76gQy9izzeZTKTK3Tw0V1uxNeRLFno4sqzXvBo5Lji
         mFx88u4z5SU9Le4pEwQhNFOtuh6QRGFC44vEZ76ikgNrR1KluTSPo7s8qKQFwE9VAJWk
         CfI0MHQZsVRLiy6uxlYBhGu8GWen0Jdn2MNGsM5Bdoh5BdnWBN7+a0dXcV3EYk6w/rGn
         8YEw==
X-Gm-Message-State: APuU4Z8WKf5hpq/6Skwn1Kyxsr5g0gMRu3m5XZIFlMal+UwNRKJtN+Yk
	uOO6xxKkutsZg5xpwIuvM2o/mEJ4W8nO637sD5D2HdnM/RwTwKVQitwBBuFUcaiC
X-Gm-Gg: AZFdTZd/BXnImafhMiUwOJ9EOX/I4l4hIevq1svlGJStl3mbz1iWVAg9ZDne9CCoXdr
	XSBg5oY+Nvyou0KnlFkyhcdq/tduXtf/FgE11RsegPKMrBUIl9R6KDVafuRzbe2c5/r4kk0fWp7
	v1BvSn3QfGXoifxM1zUfdL88mC8VMf9vFzsWSynF/RhRr3cudhLrffYpwEC4IeSHZf60PCb1L+S
	Tg6jORP89uPa8kBms0kgw6Sw5gcSg/iCUjIC1ZqKF6b+ocM+zzny2iAPVvC8peeqKbypzfMpGwE
	Sx8uyVwHP5McPfmE483DwPLJSTOQI9gJf4/4+EVtWUqdHi780PjFNdJEBXT2kex6zgiO0DkHq+h
	Tl1FJBLjQI6h6c2Vit83/urmWTk2XM5x1HsYtgNiHG2G1XbtaEfmyAv/6YP8nAB+LA6reD+/lEo
	RPpnChwM5WdnLLumXly9bwbA9RY+/PbtnPOVSuZT1gHiRP4PZ1SQgvc8Tymi28b804vCH1YsBXL
	N+7YhHQ84Jf7ne6dEpgjsr4Z0lnFzyJ2Vn/J63wiA45+wJ9ZYafT6LjJn7jTr78POsznxlGF4b/
	i34KkPYLhUcDcZYpHMTpTPFHSSR+VG/+D3QPDwuXzCADE+6D21n57T6A5zqIZnJrHDlHoc/AwNe
	a2eLQl0HykPRXNbT7o9DV+Ddr/n453E7wEN6jNS/lvm06JbCVdvReHlCK2wPnpsd71UIj9DEAbg
	MuFCHOoFpvs7IA7RoUh0U7sSezBmGGAj1YM3cPz+cu40lrFw==
X-Received: by 2002:a05:620a:8081:b0:944:192:85f1 with SMTP id af79cd13be357-949ba9dd015mr7394197785a.48.1796217979512;
        Wed, 02 Dec 2026 05:26:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm2073026985a.31.2026.12.02.05.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:26:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	jsegitz@suse.de,
	tweek@google.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 11/19] sandbox: copy symbolic links in included directories as links
Date: Wed,  2 Dec 2026 08:25:40 -0500
Message-ID: <20261202132549.117317-11-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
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

Copy symbolic links in included directories as links.

Reference: ANT-2026-J8Z4MCZ1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index c9a08b55..80fa530a 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -20,6 +20,7 @@
 # Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA 02111-1307 USA
 #
 
+import errno
 import os
 import stat
 import sys
@@ -106,8 +107,23 @@ def copyfile(file, srcdir, dest):
                 fd = os.open(name, nofollow, dir_fd=dirfd)
                 try:
                     for entry in os.listdir(sfd):
-                        entryfd = os.open(entry, os.O_RDONLY | os.O_NOFOLLOW
-                                          | os.O_NONBLOCK, dir_fd=sfd)
+                        try:
+                            entryfd = os.open(entry,
+                                              os.O_RDONLY | os.O_NOFOLLOW
+                                              | os.O_NONBLOCK,
+                                              dir_fd=sfd)
+                        except OSError as e:
+                            # A symbolic link is copied as a link rather
+                            # than followed.
+                            if e.errno != errno.ELOOP:
+                                raise
+                            target = os.readlink(entry, dir_fd=sfd)
+                            try:
+                                os.unlink(entry, dir_fd=fd)
+                            except FileNotFoundError:
+                                pass
+                            os.symlink(target, entry, dir_fd=fd)
+                            continue
                         try:
                             copy(entryfd, src + "/" + entry, entry, fd)
                         finally:
-- 
2.56.1

