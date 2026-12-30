Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660228;
	b=CIEYvbFr4PnDl67MoiKQdLGTPiV0W0VP5uRzCgOBXhvXtX8DHQ0BCRn6u8dvrV+3R5pD
	 2olkvUjdNte9hwv8powUJzrEi+03f6uX7hh+FDHgT+mpfszoKjWPSINAYsFDZo2n9SjAz
	 OTZ2O9bnKg3J7uWYTvkS6SpODsM3ZLuj56O7It7WR1jFMzhxXGSBaaMOZ3rHW9VG8+Z1E
	 HNgKSZ32FgR/ME25jMFNZLJ2PtVlLObiQjDs+PE6UxNfOZ1zqABkFPoNrIxLD9dRjJDNn
	 wJBAMP9u2H7gRyY6+T9FfKLVeMtC5DrL2ggvFgDQdiF955G67ISG4shjNtW8EFpl+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07KzIcXfoySsbg9bog4EM2WZprouK3nUqEbg6cuENTw=;
	b=JuD+p+f5ZjbFSqDM9LkiBXe0k3U9quoUB4fTZdfNrbjnXZtzu8pD1DeteG3BW6EUcTA3
	 y+D/dEP+wOTheBAYq8HToQRoKspKUhnVSc10Rg5OM8mvuT5NVOGolI6Ao56ZSafxK2Ni7
	 F/hYq76LtJgQQuIZKg7SnfxIoPlkOg9JNS6XTx4IzzrtZCWPZEet8viq5BPk67UO7TPd2
	 nCF7jh5teewsnFc4io8MYOnSSudvAKRSm/c+0Wz8aKTik2jCwnq/KWoiJdGO7EGlQI60K
	 MelnTBTmVJANdEO4qKDcxvfdqbk+2zGANEKbEGCryOc/hnoJAtM4I3T/3p5HQb3pDnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KQH0YRX/";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB0C606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQH0YRX/
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5604f82e240so107926601cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660227; x=1799265027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=07KzIcXfoySsbg9bog4EM2WZprouK3nUqEbg6cuENTw=;
        b=KQH0YRX/FFh00SIplHL68ZP01yqp/K0FrzwH6N0XZkIl+BxV1qWi1n0Du/Ejl3LUJS
         UKgBTKNZ/J/4Aps2CrsHp2y2qv9YaFWjSXQcNruaGDzO6F3gZKHE5UiIXISbk4tidgga
         BTTI6S9eFzVf6mTKA+WjJDTTi0hMVj3NMOLhav9ruLVLQKS0wOi28Aet9/kUSiqFqAkD
         ttoaoOSmdxrC+nI7fGifNyzUoxQ+rrI8T4BKOBVdCNJj+cwcjrobCdcqUy+g1AFM4mgS
         mN6X/M5A2XIrg7Kr1rltS0e+Wi5jzhpLW7tzNVPWJNJNg5b6KI2oLXH3rAt7M3m8bc5Q
         IotA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660227; x=1799265027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=07KzIcXfoySsbg9bog4EM2WZprouK3nUqEbg6cuENTw=;
        b=jBgtFWVcKO9APKFVR8OjfpJCpKCdn/lkF2vmFoECaWDn66jNPLcu76QwvN7aPlO5HO
         6XylUqfnqpsl5cvMjEHYW7bNj4zfR57owCpZglXeBgxgQ70EyVX8HTCo6f2fVZt9xTPQ
         7fA2sar9RCeOsJXRQM7ynS4PNjaEx0t6RljCqs6/8iOrp1JeCmMhKYL+DXU26UjCJWhB
         T7PEpK1xopnPLsYQO05chvWVKKGGn55sYxtDEyXW9TKFyykrJ9wZbzHdW/us1q7hrgcv
         RAgIo8/QxyPyBLhRuSRT258F7lMI6iPrigUM0T6rkA1Eaa5jnbbp3bohSdT7N1ZPC2ON
         fC4w==
X-Gm-Message-State: AB4q+uGDtV+Rp9h4XePu1pK5tHzbJ9wEoCt47M/qT0+Edf9danrsse6i
	WnTRo3WSMXa8i8uJCjO0HZs+ZkZtMFJtDNJKqWCBcm9nZCGEHyzkNV3A2snmfoz+
X-Gm-Gg: AZFdTZfeEi0a2+8jQZaD3MYIWzeLwmeaUytzxfnclz6eqddGIcCTJE1TQAgQqM8K9mQ
	gZkhRXx6ItlWMJJWZShxfSM6tIKRUZu7rReKmsojdVgsSNcZprAmR2se2gjkMpr5xxcPsxJAG6/
	ocdNp5u8eD9CdDzVM/2sbSR2IK9e2zIjqjfedukIuI1QY0qL7hmO9OAM9uz/9UIAxJwe1CGnpo1
	QmrVCUdehB4wDNyRGaDuGPpODKMAiMosnOPvWOfux2VwKu7PwKeo1YYT1i3hvVt+KEXW7cnqCEy
	N7ykWZNtF/3leMNeHJTWzs/J1g69PhFwa6okwSd6bc2O/C0BtnRboex4fDYu96It3Gw4RR/dIqW
	i0b8AZkXSgLKTvRpkQYXH2Lr26TDifTz6WyCMoFS22RWXDCbwlaN6HX5SrnbwUKd238dsF53R12
	HT2t16humhiphHyQ3l6iAeF00zueLl9jmDt81oTBdxuo6h42BwSwGaXl70np0Vq3dLrLEdnxh/Z
	FlzJs0/8Nj5XJIMB0YeXOjUofFZdgB2qLbCn//S0E2HKj81ZKWs+5N3WFcUO3/KFJIiPcbD1jgO
	HPXNyExBy+YRtUjpe/63mReuCaKdaE2OCyVh8/itB/PiBTzlg0qi77JG1y+v0VX4NZlUcEHK6A9
	bNQPi9HenZ0U7gLRe4KmAac854DE94JuE3YxH4QLZcXxHovH/ggR9PxdwxVVBicfmw0qfvwnzl8
	OnV1MvO11Q29vtM0AajUZDlOqIWTgj27mbnHwio9uGivcbA9OiQPCg1eQLHGzB1CMxV9wv
X-Received: by 2002:a05:622a:48e:b0:55e:486a:e387 with SMTP id d75a77b69052e-5608f48ee5fmr504754471cf.54.1798660226768;
        Wed, 30 Dec 2026 11:50:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 09/37] libsemanage: only refuse a commit for a vendor policy that would be loaded
Date: Wed, 30 Dec 2026 14:47:39 -0500
Message-ID: <20261230194807.4107545-10-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

A commit is refused when the directory of the vendor has a kernel
policy with a higher version than the one to install, as the policy
loader would take that one.  The check took every file for one whose
name is policy.<digits>: with policy.035 there, a commit of version
34 failed with "... would be loaded in place of the policy of version
34 that is to be installed", although the loader composes the name
with the version as a plain number and never opens that file.

Use semanage_is_kernel_policy() there, as the scans of the installed
policies do.  The function moves up unchanged.

Fixes: 678eb49d7cf4 ("libsemanage: do not leave a policy of a higher version to be loaded")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 54 +++++++++----------
 .../regression/test_stale_kernel_policy.c     |  6 ++-
 2 files changed, 29 insertions(+), 31 deletions(-)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index e38a50af1015..37252ffbee0b 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -2035,6 +2035,27 @@ cleanup:
  */
 #define SEMANAGE_VENDOR_SELINUX "/usr/lib/selinux/"
 
+/* Tell whether @entry is the name of a kernel policy as the policy loader
+ * composes it, <name>.<version> with the version as a plain number, and set
+ * @value to the version.
+ */
+static bool semanage_is_kernel_policy(const char *entry, const char *name,
+				      size_t prefix_len, unsigned long *value)
+{
+	char number[32];
+	char *end;
+
+	if (strncmp(entry, name, prefix_len) != 0 ||
+	    !isdigit((unsigned char)entry[prefix_len]))
+		return false;
+	errno = 0;
+	*value = strtoul(entry + prefix_len, &end, 10);
+	if (errno != 0 || *end != '\0')
+		return false;
+	snprintf(number, sizeof(number), "%lu", *value);
+	return !strcmp(entry + prefix_len, number);
+}
+
 /* The policy loader goes down from the highest version that it can load,
  * and looks for policy.<version> in /etc/selinux/<store>/policy and then
  * in the directory of the vendor.  A policy of the vendor with a higher
@@ -2057,7 +2078,6 @@ static int semanage_check_vendor_policies(semanage_handle_t *sh)
 	char fn[PATH_MAX];
 	struct dirent *entry;
 	DIR *dir;
-	char *end;
 	int ret, status = 0;
 
 	name = strrchr(dst, '/');
@@ -2105,14 +2125,9 @@ static int semanage_check_vendor_policies(semanage_handle_t *sh)
 			}
 			break;
 		}
-		if (strncmp(entry->d_name, name, prefix_len) != 0)
-			continue;
-		vers = entry->d_name + prefix_len;
-		if (!isdigit((unsigned char)*vers))
-			continue;
-		errno = 0;
-		value = strtoul(vers, &end, 10);
-		if (errno != 0 || *end != '\0')
+		/* only a file that the policy loader would take */
+		if (!semanage_is_kernel_policy(entry->d_name, name, prefix_len,
+					       &value))
 			continue;
 		if (value > installed && value <= (unsigned long)loadable) {
 			ERR(sh,
@@ -2155,27 +2170,6 @@ static int semanage_kernel_policy_name(semanage_handle_t *sh, char *dir,
 	return 0;
 }
 
-/* Tell whether @entry is the name of a kernel policy as the policy loader
- * composes it, <name>.<version> with the version as a plain number, and set
- * @value to the version.
- */
-static bool semanage_is_kernel_policy(const char *entry, const char *name,
-				      size_t prefix_len, unsigned long *value)
-{
-	char number[32];
-	char *end;
-
-	if (strncmp(entry, name, prefix_len) != 0 ||
-	    !isdigit((unsigned char)entry[prefix_len]))
-		return false;
-	errno = 0;
-	*value = strtoul(entry + prefix_len, &end, 10);
-	if (errno != 0 || *end != '\0')
-		return false;
-	snprintf(number, sizeof(number), "%lu", *value);
-	return !strcmp(entry + prefix_len, number);
-}
-
 struct semanage_prev;
 static int semanage_remove_higher_policies(semanage_handle_t *sh,
 					   const struct semanage_prev *prev);
diff --git a/libsemanage/tests/regression/test_stale_kernel_policy.c b/libsemanage/tests/regression/test_stale_kernel_policy.c
index 4258cd238ccf..3ad31c177522 100644
--- a/libsemanage/tests/regression/test_stale_kernel_policy.c
+++ b/libsemanage/tests/regression/test_stale_kernel_policy.c
@@ -464,6 +464,7 @@ int main(void)
 	int loadable = security_policyvers() > max ? security_policyvers() :
 						     max;
 	unsigned int before;
+	char path[PATH_MAX];
 
 	assert(max - 2 >= sepol_policy_kern_vers_min());
 	assert(mkdtemp(root));
@@ -576,7 +577,8 @@ int main(void)
 	 * install would be loaded in its place.  The commit is refused
 	 * before anything is changed, and the file of the vendor is left.
 	 * One of the same version, a lower one or one that cannot be loaded
-	 * is not in the way.
+	 * is not in the way, nor is a file that the policy loader does not
+	 * look for: it writes the version as a plain number.
 	 */
 	assert(mkdir("usr", 0700) == 0);
 	assert(mkdir("usr/lib", 0700) == 0);
@@ -595,6 +597,8 @@ int main(void)
 	write_file(vendor_vers(max - 2), "vendor");
 	write_file(vendor_vers(loadable + 1), "vendor");
 	write_file(VENDOR_DIR "/policy.bak", "vendor");
+	snprintf(path, sizeof(path), VENDOR_DIR "/policy.0%d", max);
+	write_file(path, "vendor");
 	assert(run(root, max - 1, -1, BOOLEAN_ON));
 	assert(image_vers(policy_vers(max - 1)) == (unsigned int)max - 1);
 	assert(!exists(policy_vers(max)));
-- 
2.56.1

