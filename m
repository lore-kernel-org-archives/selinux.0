Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367678;
	b=SH3BsR+nG9CdRU21MH+4t1AgnGCK8YjGEWAJeXsug81YaLtGtVPusTIMttg+A7OI/Fgr
	 5Keli3gzoevZLQyoLTbCLonrek5/EuyxMfdUP1RZDM4V5zECJ6JqIYRgsjt1vDjir9Ujd
	 UJGhHyc6SOPZ8rPfA13Nri2aSTy9a+Pcaw8DLTkVeMf/BXcPI4J+80xx5gu/6ygJfqLea
	 MAfRcRqO9y26bgN5XHk5yeTETzGnRdc2BoqZNImxS2TQ5Qar7R8fuDqdIXGGhEd10a7UH
	 feyiIU9xVINHfN0jimFnSlFvCTy/BsLasP4rUApOsT7KMz3NEQ5lDrBAhWCbo2sNs6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lMJuEYGFDF+LxJ7vU1CoLFx/HFi9A+DzGRyudP9QrI=;
	b=gGKcHDnRGvCzg2PMQMUv14nDZylx6d2rTk1vi6Gip8B7LbOdQ00GMnvhzsiI5r5RcQui
	 leN74OZwl+MtLy9X+W3Hcen4Gd9OD7wXq+ocv2hsOcDZ384yIQWGY+05zzOkmMDI187SM
	 dIJEHljFWupJ/Mi1JSQme0+rfdWK7Og8xLF2r5O7Gyrq7fLp/QjETaKwtSXNCdA1pxEvO
	 l+NnDoAlFcyOtaqBtkuUQbbR5DUgB4+weomPS0cUkp3cXbh9RYjGfNBoy/vPNJbcOxrOK
	 P7OWdc3I43cXDCkaaQ2vszKPvkxW+oTw5vmNIMqDc/WJ1XUZXpomrmUmLcyyyB35h3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NumSMWHL;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C15606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C15606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NumSMWHL
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94caa6bc4d1so164708085a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367677; x=1797972477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lMJuEYGFDF+LxJ7vU1CoLFx/HFi9A+DzGRyudP9QrI=;
        b=NumSMWHLNUmgwaX4YpkeknK5R/btj6cwwrbylLin5BYRXstECnFO4/48AN9uLz4enM
         qsQ0lkhNxacQCfEtfbZ/vHP68VuYWxFHk014JyrhBLQWITNfj2v0P03fFTMseDnAV14x
         O8q/K/JF8S8z5mB6RuU5pZxEJlUOsgYaHbOiPorUL2J9yj8C5RX410fBkNisbluBnwK+
         6FjM/XjnacfRWPNTaMEJlAyoSOpdJT8nAk0FEr7ZHdI+8CrxVjQ9eHy5qd7Syl6+Yvya
         O2+51ySisOznc4IQEs1uiyjxT9oA43u0sqNOcuZHHkDzL3xbbqYLtcIeJxtG/IeT67DE
         OM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367677; x=1797972477;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lMJuEYGFDF+LxJ7vU1CoLFx/HFi9A+DzGRyudP9QrI=;
        b=eqNAzoZq+m8KhEHHepmaEIgSqIiz8OqLgZsYY1A60IuV/IY5JjkaOXiuw2rG0er0be
         7N+dioY5uFr3bQFWpSgj5fiZb1M6wmnB4rBUDUs2hxXEUQ2yoIwmS1KUAa0Ac7XlUFkc
         4IWXAhDaw1rTtiYU+HZQc5JhyDpr8DVYGQeMp5LJzY3gxqQY17DdgiltXE8wZhd1DBg8
         DdBfADDhJpHvckyCc6hPgtvmDgfXWEkXO2iZSaGIMMgEE2I9nJVX+Jfj5CNdGgzulCHm
         fNumlNs8UVkzgOxoOcs0yxVHOWdSxyeS9O9IG6QvvSLDyh4s3wfTbJ9zPqGIMBJNqixY
         xKUg==
X-Gm-Message-State: AB4q+uEjtS7tMByS1/06eiMs/i06P1QLeCJogkZ2pqrwAAj+yLytUnQH
	+AJGJJwFdxtdLuNFBGtu1n2NFAxNFFMtxsZ+TL0RRMJxOcUb/gwJV5tRRDx91zu5
X-Gm-Gg: AZFdTZdKZBME+ycwAXRrtA0eoiuf5gnwTwD3tGQhFQZATXP4sIq5Y+PnoJWIZRoATLn
	8FXOOIRjyxDbwigjT/LwJDHe+0sIaiGbMb1ZKRRuPSPvUfZ8P3Nuchv0yQzRsKkiDzcL1/6yzkr
	C/l7+A0B78paCuSCAencRv0CyMm72ijwsO+w3xsk7fTFW4qsZ77ZRgX+Yq2UzjNRmK/AP0sFfg3
	rJ4nadHYk2HlZW7JyA7QUOKGziCkHo2GmfCE40HA2AAQX2S0S/5VW5/2Nn6Zxn51ZhoTYj9/5GI
	AgdLXEMC2dAch74AS6HmKY/JNzGOxSh4W9hdKXmvlq51rI96gKeP+HaGOanBEFo3kmyJW2nm26N
	OMoqtQDQ/gb4+zwm1gD5/JZHwcsKWYKG0HszFywAwhwWujMIr/YFN42/hH4hoEyrg9ws1h0HYgA
	Kmhz26p/+YpjZUxHImo6/TmUFeApdlSYg4NJ/UifdBKyXNX6QxXc/pmpjutMAzV9j1pl8pN1gN2
	ePDjzhWPa73g0009k/o3iNNr7KD1W8x0CWMXznnJp/5VqbLZ9C/SYHGWBnzY1sY0ZUpQcLfEkp/
	wBDvGpJwT1SdfoSAd24mfsWMd8tb7hr+y7+kLbOgxF8ix82ivIw29aRruGgdjIAfEHZT9snN0ef
	1GX/dXUoxGFiNuEmKnWbkOpXnkYyNovX0NEIytJNf2kk0fV1ofQecw7lqp6GIiiNmtYZlPRGblU
	+z9iFBJdlPo6xIe++46KJ0ink0U0iMNLvTfUDIhO0zNDNTkw3NkslMUhc8yUJhKkeuI+rZ
X-Received: by 2002:a05:620a:26a8:b0:949:402b:f1b3 with SMTP id af79cd13be357-94d485aabe5mr61471685a.70.1797367677155;
        Tue, 15 Dec 2026 12:47:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8a4c1sm30682285a.31.2026.12.15.12.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:47:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] libselinux/utils: sefcontext_compile: detect read errors
Date: Tue, 15 Dec 2026 15:47:37 -0500
Message-ID: <20261215204737.557745-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215204737.557745-1-stephen.smalley.work@gmail.com>
References: <20261215204737.557745-1-stephen.smalley.work@gmail.com>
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

process_file() of sefcontext_compile reads the file_contexts file with
getline(3) until it returns -1, which it also does when read(2) or an
allocation fails. The entries read until then are compiled and the exit
status is 0, so an existing file_contexts.bin is replaced by one that
lacks the rest. libselinux prefers it over a file_contexts file that is
not newer, and files are then labeled by an earlier, more generic entry.
A directory given as the file results in a .bin without entries.

Report the error and fail unless the end of the file was reached. No
output is written then, and an existing .bin is left alone.

Add a case to test-label-read-error.

This can be squashed into patch 42/42 of the v3 series, "libselinux:
detect read errors in file_contexts files", which does the same for the
library.

Fixes: dac8b32c1781 ("libselinux: utils: new file context regex compiler")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/test_label_read_error.c | 27 +++++++++++++++++++++++-
 libselinux/utils/sefcontext_compile.c    | 10 +++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/libselinux/tests/test_label_read_error.c b/libselinux/tests/test_label_read_error.c
index 26cc8263502e..a54ab5003f3e 100644
--- a/libselinux/tests/test_label_read_error.c
+++ b/libselinux/tests/test_label_read_error.c
@@ -231,6 +231,30 @@ static void run_fallback(const char *compiler, enum fault mode)
 	assert(unlink(bin) == 0 && unlink(fc) == 0 && rmdir(dir) == 0);
 }
 
+/* The compiler must not write a .bin for a file that it cannot read. */
+static void run_compiler(const char *compiler)
+{
+	char dir[] = "/tmp/label-read-error-XXXXXX";
+	char bin[64];
+	int status;
+	pid_t pid;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(bin, sizeof(bin), "%s.bin", dir) > 0);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		/* A directory can be opened, but reading it fails. */
+		execl(compiler, compiler, dir, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) != 0 &&
+	       WEXITSTATUS(status) != 127);
+	assert(access(bin, F_OK) < 0 && errno == ENOENT);
+	assert(rmdir(dir) == 0);
+}
+
 int main(int argc, char **argv)
 {
 	union selinux_callback cb = { .func_log = log_callback };
@@ -249,7 +273,8 @@ int main(int argc, char **argv)
 	}
 	run_fallback(argv[1], FAULT_READ);
 	run_fallback(argv[1], FAULT_ALLOC);
-	cases += 2;
+	run_compiler(argv[1]);
+	cases += 3;
 
 	printf("Label read error: %u cases passed.\n", cases);
 	return 0;
diff --git a/libselinux/utils/sefcontext_compile.c b/libselinux/utils/sefcontext_compile.c
index 44728ec6835d..a46e13b0587d 100644
--- a/libselinux/utils/sefcontext_compile.c
+++ b/libselinux/utils/sefcontext_compile.c
@@ -60,6 +60,16 @@ static int process_file(struct selabel_handle *rec, const char *filename)
 			goto out;
 		}
 	}
+
+	/*
+	 * getline(3) also returns -1 on a read or allocation failure, not
+	 * only at end of file: do not compile a partially read file.
+	 */
+	if (ferror(context_file) || !feof(context_file)) {
+		fprintf(stderr, "Error reading %s after line %u: %m\n",
+			filename, line_num);
+		rc = -1;
+	}
 out:
 	free(line_buf);
 	fclose(context_file);
-- 
2.56.1

