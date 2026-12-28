Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492168;
	b=A1UFuDrlnWSo73ztCnWj2ubUP5e/UK3MiK2/vXdV1OziWza6UtesWspDVT2eAOAUU8yX
	 xzTy1mZN5x5aH4MxdqlMf5SRPFG1XbLReF5fTzt6uyqm4tWrDw0y2pRbroJ4BnlPwpn2U
	 uQiwp3dM1kKc4zyy/MPuolKYbcXM4ADb7smyXyFq76tMWKvvHldUi0NhfV8+bryvOMT0D
	 1+s+xecK5GfZF+XFaTgtIJzZdAx3zx+N1xXSoW5HeVFXLCwQBfTe5/5Fd6+0A74DnwKPf
	 4j+HqE54DOBneaLnUGKIvt0hghxCA3x2Oh6hMv3AQDigudUTgSyXxZm/uNWBmoy2mJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xMBvXf6S1SvYlW53JjG+oydYATXDh6A11WNGRb16NvY=;
	b=3f11nb2wLFqUudhdUxn/UYMYbASMs6L/AsZ9o62CIpixS41h9Zs2+vse+75XojHbXox1
	 7UDi+arsegrlosqAeR1Be7MMqB9mdQA+Hgw3WQ8ElVU8phiaJTNBQexbyCh/AoE1QODim
	 aKNTh1+1OHdjtyj0tTNchjl8Vf6u9NRGGj6HJBxa73FTdpjKQkR+Ofo+3Wd5L8mLj4e7C
	 IR9EC2NVIkkijXVjihK98IW/LDYpHlKQcB7PNuLfYJOnOjuqWRzTjkwXU31JGT7wyOyNa
	 fiumAybZYT5HyBa9DNFC2cCCFDlyi/WWPGIoaYbJAe2ltNpF3P/CeOpJbnn5DHXYb0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaIjV2F;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082A3606A6A1
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082A3606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaIjV2F
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-953020da262so852634785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492167; x=1799096967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMBvXf6S1SvYlW53JjG+oydYATXDh6A11WNGRb16NvY=;
        b=UcaIjV2FB4PUn5OiVwNHnGxbOwcXZVM9pwpXj3/L7XZRCusTmqzn3AghYLFrMhacRP
         yndOdjJT6GwX50kj1KJ/RNd7UYmqIPaJT71TW0L9aUmDW3f47RLx66mu5TSrluIyLuue
         8f432Xh0GaG/waLyMookuf5YQ5rcYsSLuq9aZ264Of4R+hVJseqUcplU2egjb6aJOs68
         oyHO7/EutaM0M3ITDEdxOCRu/uMPUCgd8KYNcZnxUPNQvcnOHXoc6vhHVBA/idR3OiRw
         RjVZezcpu4qoOP3mtLf/c3goK6uEguiSBFZTLd25bQbZV0nqqMry1BuGjcyyc0KNx4Vk
         I/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492167; x=1799096967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMBvXf6S1SvYlW53JjG+oydYATXDh6A11WNGRb16NvY=;
        b=R7Qfv+1tvRWsA9iEIDzltb2R8Rt89EC3z71thSO90na9Dbf/TiFHjRZE8/ayF0lolv
         OWOc151EVIDuF0wInrNYsxeLQWL6Ytwl3o0+zI5XYLx7zm6zFR549KYKTCMkPGcMmiPQ
         8uhwk18PAEYpoQyBkBM0m0hFYETrwRpN5WQQSe60Jh9FZwYyrNtsZUnhlCY0Lhfdtgim
         jy8N3DbIKW5a5bbxlKsZMKmG+Tuej/+j9YtgAbu0hEnXv/ueb+aTNpB0ii8uz90u2U+v
         9inCNMKw83EpA8VTcey9ue+MCyGzGPP9BD/gVaBl1DvtUYL+k9yFXJYR/OF9GTIcjdEb
         ZA/A==
X-Gm-Message-State: AB4q+uFyBi4kvmpmQpkgXSdVAqXl4zTL0Krqs4OvmnF7uRH/Zo/OCI74
	ZU+s5A4b9VUPbH7sbbcScDNy1MdPWtAiIOCeDxTiCeDOhvM1TLcJ7BMvPuD3SoXR
X-Gm-Gg: AZFdTZedsy2f1pjQ406Yr6Lp/Ua3HzbdkEOysZ1rDEujqfPjBJRWVJ2iYtL3DbLSWke
	FbKoYudK5IqX0SOL7Ze+u5E/Om2Js0BeFportmsTTtysuMoRWi9PZ2WUMA2Nl3Xsxt5eyLI6FOl
	wEegCN9RaraQiUMQvzNPV983VldqcWpEpHsW7t1ku3YSZS8Hylmsj+wzpokezO199rUZB/JQRI4
	kWvo28NvUQ9fQhzO0oR/oNesZb04iTnPLYCPJ3Il6yAELqljLeeh1Bvgyuv7Aw9THbx8chSOMcm
	i6nsVPQBm3ArwjP3/b7VsXqhPW8vCnaSiI5yoymDDJS9EyEz/H9NZEGGVKBBUZheP+3KsgfX6dy
	vEa4+yoKAdSNUyiiMECHAqElQU6QHAW2hw8c5NDfKoAcDgfezikBNoJwCyvfmMrVXaIW8Ug4Lje
	sqibdq5B7p6E5v9sIfL2bEA/uVMBWojSyUN8EF8QMGQYLiAiEFwTK9bArk6FMX+OQR2p/vS94+7
	B+fog0qGuDeDFfQ4OR3vB+ECSrv5QDm9AfSb5G5ODG5/AQIoRkfJjL3oHASwo0zBoCYfssuhwcb
	TbiK48txQNRKOBLTPIa2uSw6l9GRBwFMwRYGRzJw0CKQ3nydo6sxFX+aaKZG2KHqu32yza5CjEg
	tT6RI6sMdY1ESY6zNz8iR6mdJCHbomCN1j3MTCadsCfEMTp5cW409F9CYxicsxfpcgejH7pUm2J
	K2/hC+uK/2F1Sj7tJtnsBAhr+zFE05xHXGY3oX8A4PkPcu4kWuovf+IdzpIAMv8B6UkoWw
X-Received: by 2002:a05:620a:45a3:b0:949:5e26:e92c with SMTP id af79cd13be357-9562ba389c9mr3871569585a.72.1798492167031;
        Mon, 28 Dec 2026 13:09:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 231/423] libsemanage: do not free the strings of a module record in the bindings
Date: Mon, 28 Dec 2026 16:03:02 -0500
Message-ID: <20261228210648.3758819-231-stephen.smalley.work@gmail.com>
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

A script that reads the name of a module record through the Python
or Ruby binding and then destroys the record,

    rc, info = semanage.semanage_module_info_create(handle)
    semanage.semanage_module_info_set_name(handle, info, "mymodule")
    semanage.semanage_module_info_get_name(handle, info)
    semanage.semanage_module_info_destroy(handle, info)

is aborted by the C library:

    free(): double free detected in tcache 2

semanage_module_info_get_name(), semanage_module_info_get_lang_ext()
and semanage_module_key_get_name() return a string that belongs to
the record through a const char ** argument.  The typemap for the
char ** results, which the caller owns, is used for these arguments
too, and it frees the string after copying it.

Add a typemap for const char ** that only copies the string.

The test needs SWIG and the Python headers and is run by hand, with
"make -C libsemanage/tests test-python-module-strings".

Fixes: 1875c85d5baf ("libsemanage: add functions to public api")
Reference: ANT-2026-VBDSMKEJ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanageswig_python.i         |  5 ++
 libsemanage/src/semanageswig_ruby.i           |  5 ++
 libsemanage/tests/Makefile                    |  5 +-
 .../tests/regression/test_module_strings.py   | 88 +++++++++++++++++++
 4 files changed, 102 insertions(+), 1 deletion(-)
 create mode 100644 libsemanage/tests/regression/test_module_strings.py

diff --git a/libsemanage/src/semanageswig_python.i b/libsemanage/src/semanageswig_python.i
index 797709e15a32..516d69d02634 100644
--- a/libsemanage/src/semanageswig_python.i
+++ b/libsemanage/src/semanageswig_python.i
@@ -151,6 +151,11 @@
 	free(*$1);
 }
 
+/* const char ** results still belong to the record they were read from */
+%typemap(argout) const char** {
+	$result = SWIG_AppendOutput($result, SWIG_FromCharPtr(*$1));
+}
+
 %typemap(in, numinputs=0) char ***(char **temp=NULL) {
 	$1 = &temp;
 }
diff --git a/libsemanage/src/semanageswig_ruby.i b/libsemanage/src/semanageswig_ruby.i
index 18ea6841a7a1..ec2deb46ddfc 100644
--- a/libsemanage/src/semanageswig_ruby.i
+++ b/libsemanage/src/semanageswig_ruby.i
@@ -27,6 +27,11 @@
         free(*$1);
 }
 
+/* const char ** results still belong to the record they were read from */
+%typemap(argout) const char** {
+        %append_output(SWIG_FromCharPtr(*$1));
+}
+
 %typemap(in, numinputs=0) char ***(char **temp=NULL) {
         $1 = &temp;
 }
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 57cf67e9bbae..75f8e85136ab 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -174,10 +174,13 @@ test-genhomedircon-minuid: regression/test_genhomedircon_minuid.c ../src/genhome
 
 # Requires SWIG, Python development headers and the built shared library.
 PYTHON ?= python3
-.PHONY: test-python-module-buffer
+.PHONY: test-python-module-buffer test-python-module-strings
 test-python-module-buffer:
 	$(PYTHON) regression/test_module_buffer.py
 
+test-python-module-strings:
+	$(PYTHON) regression/test_module_strings.py
+
 test: test-port-legacy-range
 test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/libsemanage/tests/regression/test_module_strings.py b/libsemanage/tests/regression/test_module_strings.py
new file mode 100644
index 000000000000..8509d7bd6396
--- /dev/null
+++ b/libsemanage/tests/regression/test_module_strings.py
@@ -0,0 +1,88 @@
+#!/usr/bin/env python3
+"""Generate the real bindings; strings read from module records stay with the record."""
+import argparse
+import importlib
+import os
+from pathlib import Path
+import shlex
+import subprocess
+import sys
+import sysconfig
+import tempfile
+
+# getter -> (record type, setter suffix, value); modules.h: "Caller should not free"
+BORROWED = {
+    'semanage_module_info_get_name': ('info', 'set_name', 'regression-module'),
+    'semanage_module_info_get_lang_ext': ('info', 'set_lang_ext', 'cil'),
+    'semanage_module_key_get_name': ('key', 'set_name', 'regression-module'),
+}
+# A getter whose result is allocated for the caller: the wrapper must still free it.
+OWNED = 'semanage_context_to_string'
+
+
+def wrapper_body(source, api):
+    start = source.index('_wrap_' + api + '(')
+    return source[start:source.index('\n}\n', start)]
+
+
+def exercise(case):
+    semanage = importlib.import_module('semanage')
+    record, setter, value = BORROWED[case]
+    prefix = 'semanage_module_' + record + '_'
+    handle = semanage.semanage_handle_create()
+    assert handle
+    for _ in range(100):
+        status, item = getattr(semanage, prefix + 'create')(handle)
+        assert status == 0
+        assert getattr(semanage, prefix + setter)(handle, item, value) == 0
+        # A wrapper that frees the record's string returns garbage the next time.
+        for _ in range(3):
+            status, result = getattr(semanage, case)(handle, item)
+            assert status == 0 and result == value, result
+        # modules.h asks for this; it frees the strings the getters handed out.
+        assert getattr(semanage, prefix + 'destroy')(handle, item) == 0
+    semanage.semanage_handle_destroy(handle)
+
+
+def main():
+    parser = argparse.ArgumentParser()
+    parser.add_argument('--library', type=Path)
+    parser.add_argument('--case', choices=tuple(BORROWED))
+    args = parser.parse_args()
+    if args.case:
+        exercise(args.case)
+        return
+
+    component = Path(__file__).resolve().parents[2]
+    library = (args.library or component / 'src/libsemanage.so.2').resolve()
+    assert library.is_file(), library
+    with tempfile.TemporaryDirectory(prefix='semanage-strings-') as tmp:
+        temp = Path(tmp)
+        wrapper = temp / 'wrapper.c'
+        # Inspect both bindings: an allocator may not notice the second free.
+        for language in ('ruby', 'python'):
+            subprocess.run(shlex.split(os.environ.get('SWIG', 'swig')) + [
+                '-' + language, '-I' + str(component / 'include'),
+                '-I' + str(component / 'src'), '-outdir', tmp, '-o', str(wrapper),
+                str(component / 'src' / ('semanageswig_' + language + '.i'))], check=True)
+            source = wrapper.read_text()
+            for api in BORROWED:
+                assert 'free(' not in wrapper_body(source, api), \
+                    language + ': ' + api + ' must not free the record\'s string'
+            assert 'free(*arg' in wrapper_body(source, OWNED), \
+                language + ': ' + OWNED + ' must free the caller\'s string'
+        output = temp / ('_semanage' + sysconfig.get_config_var('EXT_SUFFIX'))
+        subprocess.run(shlex.split(os.environ.get('CC', 'cc')) + [
+            '-shared', '-fPIC', '-O2', '-g', '-I' + sysconfig.get_path('include'),
+            '-I' + str(component / 'include'), str(wrapper), str(library),
+            '-Wl,-rpath,' + str(library.parent), '-o', str(output)], check=True)
+        # Make freed memory unmistakable where the C library supports it.
+        env = dict(os.environ, PYTHONPATH=tmp, MALLOC_PERTURB_='85')
+        for case in BORROWED:
+            subprocess.run([sys.executable, str(Path(__file__).resolve()), '--case', case],
+                           env=env, cwd=tmp, check=True, timeout=30)
+        print('module-strings: 3 getters, 900 calls passed')
+
+
+if __name__ == '__main__':
+    main()
-- 
2.56.1

