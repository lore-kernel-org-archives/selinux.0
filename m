Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365358;
	b=izcW1NcoMiUEtAO2MZFnri8S+mKyci2XpDs6qVBD8S+VDysg2rPNt/S0gK1qS/nweFRc
	 OnugoTpWurb3ruj7RdTkEOqmXSfhNcCyWaAr8j0F176WY9P3aG66kTvtQHmTh+Ah4Go+F
	 oGHNRbLLnrTBxG2hVvYg8dYYDEFG5CrlmW/tCdF40gUwvXmYEd90WLhf4o7ppsDVx6iUd
	 wN/uL+/yFk81071TdMENxd+fQSY0ZcNEJBA8NxyW6rGS8h/MRD9mi5ydIHYTqhdy+G9gm
	 U/TwhL7h+8wgnFDxL8fj3Qq4T19Boqf9Gx+N168ksE5lGgPNZOGvq94WrSK9l3dd/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
	b=MCpg8Rq4IRtJ3DogTFZU0Z3j5w6jTKYY0mZxUMb5LrnqEUXAzNIs8p3LzwPapQ2l747b
	 crkJRL1z1atQxMTfvCULjPI7pzipMi8ivdNCACK4UjZHY8bcu7cbZFbdo/6wWSD+UhAnO
	 RbHQV0MvyJGNMYIjB/OjVbJF15gboaKS4eHov85Z2VTkULyqigchpZrfFr3trp65O3Io6
	 fqUdGWmD+nZL/vq2y4EEW6GFqBjXhXfoYh3MIZZy5ZBOeGBX50LEDp4NR3RSfUVPFqH1/
	 KEfihCbIpNH2Nc5A5B1tpyXNqiE71cTNVx+WhTURjaHLQ2Ogckzhwf3idaJCJbMVB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u86Usx/a";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B824606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B824606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u86Usx/a
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c526cd606f0so196369466b.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365355; x=1797970155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
        b=u86Usx/aBetIn9Ke/tu3hfzW535NTFZiYi7jFYk73/o/Hz+HhYpj3hBvJHuUjcsOUV
         ZUpKLqDwI5Ig7OYSueTeMQpA+IBDZsNyuUBEgsVPje8lM+luW1Ft0dLL92gSrBJweWj2
         jciXsQeFKJWwQox7EsWI58w2ryswiDhRScheuh62X7x2LfOErCjtVW43lf+RtbJILBP9
         0JNQfKqPHzlUu4I850Bdc0YjYgiroRPrxa8zRXKbT8VFhWZhZgqtfkG6iQo1ApC61JxX
         KbYhtSwM8z7Iqym30DiO8NOSUTqJ0PB1YaIM9VkbHoaWA77HNlFzHxxzZidCPB8cRAtj
         P3ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365355; x=1797970155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVHrVMeN8WwzIgnac7RSLhDdy9+sJa/8/BngiEhftas=;
        b=XxQ7XdrWj7QwmyisRrnyLWG/Yy60UQF5YsZCUUHvfGys7m4YpQsOMMiout7G5amGRo
         rwlj32C9MmHxTnM/oXi3q5zlP5VfBvyPvh9euL2fSNN98QwMktMkmb5kuRXO02uFt8Ci
         nSAAwUYhSVEGsCu9LEgStMDD2FRjQLkwEog+cxUd/6nHYI1pGk4cchspY/ijYpIPTPWJ
         Ps41UYsP7Z8/FIEkye4CU5SX8tOo5NdolulpV63cUzYkvmtuggKf0+rjy17usKOyetRt
         gBRLorNderN7ORNlZl4xxpC5HIGAMzh/0dALuxGXOUZzSrOiFhZERsSVr3+Wuak20ihf
         AOpA==
X-Forwarded-Encrypted: i=1; AL+hErHnEwaFnHqKbNRGxoeaF4L39rATbF+sXRE7hvggzjtOdRSI2qQ/H0OI+NFoSSFdVFOfRI792YLf@vger.kernel.org
X-Gm-Message-State: AB4q+uHsgRlZCxLD96713RdiK1dbvkpLOoG1/j2vJijH/j7/A/cRrWqe
	qUyxMePmXM+O1rvnG8Ixrzqy5WqEZNHUo9OOcitmwe6srWslyt/+nJ1FR6krKj+u
X-Gm-Gg: AZFdTZdoGRFjCZBvzQwxw/vbrOGgnJJd9obecDei5H72cZ66JgtjjvzsASjckRaVbn4
	DdPE8utyJo2Sd67aS8VShPRbb8FL0MAml//j6TlWeBzxMDvvl+ayTgDNdaZTWHz8n9iKGRLuWQk
	G+ZX3w3KezGe+B5lsJAWSKkawjfrWA6lyiv785wUQQeH6uckf45FAa1AaG44ruyOlGBH6DrmqPj
	DbVnMwBfrF+ID12QZ5D+djT8/sK/fBY/+jE6266qCH4KS3gQ4KEDjfTeoHFBsRtWKxaV3hvsqN6
	dE8REK9MFNRSy3l85VsCApK592bdT7uk2MZBk7Z4jYrrP7ySDur0EQEtZGlKsooTk7/XL8TNaD6
	KzTtajhDbiHWuO2fucFB22HkHq2FxTBh1jGCnDTjzuSBqEHgQErcOGgYM2pr9jWbWBu3CSi7UXP
	ZbAOKBT01iIyB0gl6tPM30TK4WV527xfIablEayQd6OhrO6T/pizkqhDvV9rq/0HgMMpzCVk7CE
	FB3Am0SKHZD21ail96YnBLxrsm49F0L7cTi9WrBbZ/h44KzROuDrO9aYk+DKvAVlERts2vdGcJM
	D5D+UkQizl2cGz8j7eN1kjYGhMBjS8CYJ1Cd91QPJ3Idh9dZiNG3/OQ3m6bVLMlA3Pt9X6rkGMb
	Wywt7xQcR2N7Fh0JiZ8rWcxFy/i6S
X-Received: by 2002:a17:907:3da1:b0:c4d:18e2:e66c with SMTP id a640c23a62f3a-c566e45b20amr58379766b.18.1797365355274;
        Tue, 15 Dec 2026 12:09:15 -0800 (PST)
Received: from [192.168.82.112] (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm10655366b.8.2026.12.15.12.09.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:09:13 -0800 (PST)
Message-ID: <8fc0fd0b-7c4a-4751-8b4c-6c29f9ead372@gmail.com>
Date: Tue, 15 Dec 2026 21:09:12 +0100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and
 writes
To: Kim Sondrup <kim@sondrup.io>, David Howells <dhowells@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>, Paulo Alcantara
 <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>,
 Paul Moore <paul@paul-moore.com>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 selinux@vger.kernel.org, stable@vger.kernel.org,
 Bruno Thomsen <bruno.thomsen@gmail.com>
References: <20261203120210.2-1-kim@sondrup.io>
Content-Language: en-US
From: Bruno Thomsen <bruno.thomsen@gmail.com>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 03/12/2026 13:02, Kim Sondrup wrote:
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>    avc:  denied  { read } for  pid=... comm=...
>      scontext=system_u:system_r:container_t:s0:c355,c657
>      tcontext=system_u:object_r:cachefiles_var_t:s0 tclass=file
>
> Cachefiles opens backing cache files with the cache's credentials, and
> Documentation/filesystems/caching/cachefiles.rst ("Security Model and
> SELinux") specifies that it should switch to those credentials when
> accessing the cache. However, cachefiles_read() and __cachefiles_write()
> do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
> revalidate access against the calling task's SID via
> security_file_permission(), which gets denied.
>
> Switch to the cache's credentials around the read and write operations,
> matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
> access checks remain enforced on the network filesystem inode, so the
> task gains no unauthorized access. With this change, cache reads and
> writes succeed under SELinux enforcing with zero denials.
>
> Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kim Sondrup <kim@sondrup.io>

Thanks for fixing this production issue.

Reviewed-by: Bruno Thomsen <bruno.thomsen@gmail.com>

> ---
> Notes:
>
> - Testing: Tested on an NFS server VM and client VM running SELinux
>    enforcing with cachefilesd, mounting with -o vers=4.2,fsc. A podman
>    container (container_t) reads a file twice, dropping the page cache
>    in between.
>
>    On 7.4.0-rc5 (Fedora Rawhide):
>    1) Reading 512 MiB with dd (readahead):
>                           cache reads  failed  NFS READs  AVC denials
>       without the patch        1022      1022      1024        1022
>       with the patch           1023         0         1           0
>
>    2) Reading 64 MiB through a MADV_RANDOM mapping (netfs_read_folio):
>                            first read            second read
>                            cache writes  failed  cache reads  NFS READs
>       without the patch        16384      16384          0       16384
>       with the patch           16384          0      16384           0
>
>    On CentOS Stream 9 (5.14.0-769.el9): 1024 of 1024 cache reads failed
>    without the patch, 0 with it.
>
>    On the Fedora debug kernel (PROVE_LOCKING, KASAN, DEBUG_ATOMIC_SLEEP),
>    both tests pass with no KASAN or sleeping-in-atomic reports.
>
> - Note on netfs ordering & dependencies: Moving the cache write into the
>    reading task also allows a confined reader to reach a pre-existing netfs
>    bug where a truncated cache write (e.g. from an unaligned RLIMIT_FSIZE)
>    causes a NULL pointer dereference in netfs_retry_write_stream().
>    That fix stands independently and has been posted to:
>    https://lore.kernel.org/netfs/20261203104718.2-1-kim@sondrup.io/
>
> - AI disclosure: Tracked down, investigated, and drafted with AI
>    assistance (Claude, Gemini). I have reviewed the code change myself; it
>    cleanly follows the existing cachefiles_begin_secure() /
>    cachefiles_end_secure() pattern already used elsewhere in cachefiles.
>
>   fs/cachefiles/io.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
> index d05059822..3f68faf19 100644
> --- a/fs/cachefiles/io.c
> +++ b/fs/cachefiles/io.c
> @@ -83,6 +83,7 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
>   {
>   	struct cachefiles_object *object;
>   	struct cachefiles_kiocb *ki;
> +	const struct cred *saved_cred;
>   	struct file *file;
>   	unsigned int old_nofs;
>   	ssize_t ret = -ENOBUFS;
> @@ -159,8 +160,11 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
>   	trace_cachefiles_read(object, file_inode(file), ki->iocb.ki_pos, len - skipped);
>   	old_nofs = memalloc_nofs_save();
>   	ret = cachefiles_inject_read_error();
> -	if (ret == 0)
> +	if (ret == 0) {
> +		cachefiles_begin_secure(object->volume->cache, &saved_cred);
>   		ret = vfs_iocb_iter_read(file, &ki->iocb, iter);
> +		cachefiles_end_secure(object->volume->cache, saved_cred);
> +	}
>   	memalloc_nofs_restore(old_nofs);
>   	switch (ret) {
>   	case -EIOCBQUEUED:
> @@ -310,6 +314,7 @@ int __cachefiles_write(struct cachefiles_object *object,
>   {
>   	struct cachefiles_cache *cache;
>   	struct cachefiles_kiocb *ki;
> +	const struct cred *saved_cred;
>   	unsigned int old_nofs;
>   	ssize_t ret;
>   	size_t len = iov_iter_count(iter);
> @@ -351,8 +356,11 @@ int __cachefiles_write(struct cachefiles_object *object,
>   	trace_cachefiles_write(object, file_inode(file), ki->iocb.ki_pos, len);
>   	old_nofs = memalloc_nofs_save();
>   	ret = cachefiles_inject_write_error();
> -	if (ret == 0)
> +	if (ret == 0) {
> +		cachefiles_begin_secure(cache, &saved_cred);
>   		ret = vfs_iocb_iter_write(file, &ki->iocb, iter);
> +		cachefiles_end_secure(cache, saved_cred);
> +	}
>   	memalloc_nofs_restore(old_nofs);
>   	switch (ret) {
>   	case -EIOCBQUEUED:
>
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> prerequisite-patch-id: f31e2ece0968c9e7f898df7223a32b9a39fa7f79
