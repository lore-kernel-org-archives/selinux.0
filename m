Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742562;
	b=rN43F3n+FsPj5WRddV8fbTVD05ZOWQIPAIWHaMs4orK/WiElKMCrUCvqras7An9m4F4y
	 aJEJgkoIO5Bth8OCW7oO0zpbxUh+4yrgbEZN8282izWrQ62+R5QJ6dy3hASd+CiTGM01U
	 mP88zLBMbNKdeAcFJW/glr4VbLJSr8QX2JAAGpf5aAAACczvIkbVoR/q/aBIqsw8Y7YP+
	 kh3Tkr9We8rpd6gQBH+hVPnVCqtHqix93AXVVQSov3XuNvHxi+lvTfA9pLlw7IpCv+yO1
	 mMjI5iuqSQtIGvIHQu8kSScK1c33hYUvH3v5H7QK/bEVS161aShzxJbrueuad/3v2kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KL2uQChKc74DCGfSLHSTU6AvRVK6VcGS3ww1qjXZenM=;
	b=Cts4M6Gcfs3tkBnF6Nw24TDLWjP6VRquQXbd+rd2OMiGJ7xiAUdkaczj/n6xoni9F2OU
	 2wP62vI7s97TVLGtef9EHvUD0TYzG56JuJPH8L7B5zyLJ6pjm691eg8Uk8A58cFfZh913
	 tR5K907cMlkGGmNwnPsEwkaaXXif3/m5UVxhYo7JVExkCe8MIPpU0R4AHzuw8AhGmtLsn
	 detUVC7aPY1maUbwyBzQ754LZuMFz10gC5hT7fqVoyzy5nYofjOpNmmnzTZi5ms975hf/
	 vwBQFV/WfqQ3IpEr7phIJ9c6yIxRS8D8wi4O5OzrXGM2ZL24XUT4f+ivsFf0o98uKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3rheC2V;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAE4606A31F
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W3rheC2V
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c91e29ebaso1115102085a.0
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742561; x=1799347361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KL2uQChKc74DCGfSLHSTU6AvRVK6VcGS3ww1qjXZenM=;
        b=W3rheC2VUAiRKvwPpg6eluj8BWMzoSoRmy6Ld5cwyidvFU1hzWR6o18topCQrZyGfp
         IFbdP3gdm4rZSNfqrUJxSNx22VnNSHQl1ZoqLWSyRaQ+hJuqNEGEQxBb19Jj5fmooV4R
         ZvGuDPT4KDAxS9ezPI4Nvk15K79vC0qMQ3Ay8GuQ2WpeDIYfXrTtC6YG5PbWQUbMZ/6n
         b+LCkHS6jzPByy/KLiaIxh4LWXA0D/jsJ5x6jH8QgL0+SvqDXtYp04YTd9JHTy5p3WcE
         fLuarA2xuLREcgxiYBDNJivg72e8Zu6L+a85mjktwoBCpKSF+aFW3uuJhD4KQUg/sV/w
         MFbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742561; x=1799347361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KL2uQChKc74DCGfSLHSTU6AvRVK6VcGS3ww1qjXZenM=;
        b=M1ij60FIs0w7hpgYZCTPusdMstUpHsQIoXq84/vmbrywFb4maplK8xu/lLBrZFMpCS
         v+odor5lYGNK4MkIjej9VfO32wHd+elDJO4TA4achq/8JiuUpapqRbMGJja4nyskEnbP
         BBYVnzg/yH+0q8WmAuljhnB6RUdqT3KjbJq7VpOf7e6IRfRcC54zJJmVmAqOb1OIE+mE
         RcaoJdlwPmpEXcEAOjFPHCnoB/YmIGg4wAFKR+70a44oJAQTPj3itviGFR4AfopxoA4r
         ve0fmKRf7JA1Y8adnnykYljFnunHRIy7+QFChvYQuPuBRHchmrvxC1YQiu5R4KawdUNG
         XgUA==
X-Gm-Message-State: AB4q+uEhjPIxtaZUEtvrppb24ScB5ExhCFXFYb4+bOfh4Wawvfiv0Ms9
	s2OdMPLAXRBzNGjk5PF8myKQHGbIV9sss18W9EkDqaEjgh2qbYqNC8J5P654+AnD
X-Gm-Gg: AZFdTZfZ6dOClDjGBDIjZIJFXfIB6++rmdBytPfEOx+GVhO3Iw8BiF/CVkdeEe9HTpG
	LrtXdUV17qsyx2mpUsVl+9C+9RQK2Zh74PkstokSmV5YLxqbywGIps1tlff5VBMzcTE+ur/Ygvh
	LWrSFr3bxaf7AzTLPDvMgG02Jm23cKcfKcW3wbsug1Rscq3W2Lvd3iAem8VdSHN5h/cHOPcYMKD
	qQADhsL78XyP6owzpLbDjVVLPzVtUVKvrB/7oeAEGMLXAUOqIw+fcuqGA+rWmBVPZdIFN+I1TnA
	JU7og4zguaWDRiAkcNISB/evdA/xmcO8BbCn76Z1ot8dylV1BydCPUjSCfO5i0KGa4EpP3qRJJe
	2RtirC0z5hdvuKeOBKCkvXw+MJ+O/50NsZ8hCDmaeLvfNIQBn3w5VMmvpEVhQldz955xc7qzsfo
	N0Fe9OmICFrjeo0MqC8ZL7NHI0XG5vg8OzM87eiReLTpOmrYCeZBxjlwrVCxveaNQZ+cE5s+CI6
	rwdEhhfoKn3F+C/ByTLnXwqjoy0CxLzlfCfXRxIC+i8hskET7vddeQbSM+oq6N462VVLZoQGQFr
	HW5nuqr7GNPF+MYmLutWFHTiUhkKEuhvXF1bnIlJ5cW3kUPXj2WfS/IkjzvKkI3j75sw9q3GEFM
	eKIC9AzafJ5v6Ys6tipqGeTdHZ3cKJESM8COEVEqoWi+buuBihHAAz7EhdUbgm15Y7ww06BfrJh
	8iA5IYrbK5fNRqUQm60FwH67tQBg3Td5dKF19COAbu+fjAplANyjjt9rnr6VhaE60ZpfWW
X-Received: by 2002:a05:620a:f04:b0:952:1549:b722 with SMTP id af79cd13be357-9562c1f054dmr5448622185a.57.1798742561628;
        Thu, 31 Dec 2026 10:42:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 9/9] ci: run CIFuzz for pull requests against any branch
Date: Thu, 31 Dec 2026 13:42:22 -0500
Message-ID: <20261231184223.539356-9-stephen.smalley.work@gmail.com>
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

The CIFuzz workflow runs for pushes to main and for pull requests
against main.  A change that is staged on another branch of this
repository before it goes to main is not fuzzed until it is on main.

Drop the branch filter of pull_request.  For a pull request the action
fetches the merge of that pull request from this repository and builds
the fuzzers from it, whatever the branch it is against.

The filter of push stays: for a push the action looks for the pushed
commit in a clone of the main branch of this repository, and when it
is not there it goes on with what it has, so a push to another branch
would fuzz main and report that.  So does the restriction to this
repository: in a fork the action would still take its sources from
here.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .github/workflows/cifuzz.yml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/.github/workflows/cifuzz.yml b/.github/workflows/cifuzz.yml
index c3b57e27d1b4..90f32098e1cd 100644
--- a/.github/workflows/cifuzz.yml
+++ b/.github/workflows/cifuzz.yml
@@ -5,8 +5,6 @@ on:
     branches:
       - main
   pull_request:
-    branches:
-      - main
 jobs:
   Fuzzing:
     runs-on: ubuntu-latest
-- 
2.56.1

