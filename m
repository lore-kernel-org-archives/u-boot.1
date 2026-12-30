Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8A3606A696
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cBoH9nps;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eucWXdPd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39952606F3;
	Wed, 30 Dec 2026 18:53:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OY2ImRYzg-5P; Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B6B9F606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656810;
	b=qAyXwhRoq+c+Cffxfo2zvOtffi8gFITAT0B6/uz7dfPXCiG9rb7zCBS2PceTl4vQupWv
	 A7h218AI1mh1wq5zxFOLPXrKr+JOv7nYwizNo2GDkOu8lTN5bvkNO8M+8t5SuGVO7HFbA
	 heZ1jD4tAW2XkEB5JbzQt5IcHSW6b7WA3SWCSlm6DsbKSq3MKyNNbCFNNbDSK5R1CjtSq
	 WGHs19qfcrPI8GmjDRLxf3l8s+yYyp7vvz2WAkUIGmhuH6xEHf71UreGZ6OdNcxmuqOw1
	 Gj5DBmiqRcYOIcTl/FKI16StPreYZljX0gLrweov4XvFvxcx3Sq4YTtV4Mno/lIwudg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4gGuksFgDfKtJ8t++eyUutqGTMQUXWWGa9S1J+N9F7c=;
	b=GOXEMgLqsEEvRU8yVKDH2dSJVyBAnb8g1peZY5FUHSY8O2qsime5spfmshd/eE1wawe4
	 kYUzK6CWLYIcBqG/AHE+CTbD9QgwJfbwfIS9OjJGg8NcE+yognVOpgXWWZ7EqQQFMK8SR
	 nUXHVBW8SyT3KZdnSnfNWVUTse2tJbuY9St1kElFlxoFupJ7UNg9MJlc3cZDOEZpGF0bF
	 3aE3TlwU28mIx+EJc9Ih1lRUWJhuugHvBzwQnQdy4suo8SYVWvVpfZGm772/FZ1e5PTQV
	 um+6qxY5oxFlS3MkyNGJU/lzhlWP3hIyXCUYr33Ad8MsaH/mT2QuTmWbMCdB9KSCO9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656810;
	bh=4gGuksFgDfKtJ8t++eyUutqGTMQUXWWGa9S1J+N9F7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cBoH9nps4NEOlsJy4iY1t/LwGgXryifW0Y+RR3S/P2nphrzs2NlHxHSsnBVrLkEuz
	 s2UIRZ7B+FJO+TlXND/LFnKPyCaZiClWaAptookxnrEtW7PpMCkDygcVj4ZB97hj7I
	 FeurtUWRCbdrZ+L6YTrddwPXVYWRuc+C0AGqlknOOvpJz6Z96fCChcGHavrUyET3A8
	 1YxhVxMuDr/r48gmM4zJ4SfJDszpymaZrQlucRwve2G8W7GAMD1CyzYC5dhs6FgCqf
	 2uvcab5JTe7J2Ej4fZ/nmOQm+ttSvdU8IkKAPitnJ1ohnYiYnK2/bZspEhsSmTUQOF
	 jW4vDO+WkVVlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6B9F606CB;
	Wed, 30 Dec 2026 18:53:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 531E6D32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 389CE80AE7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ruyb4_tiwtMx for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D1218809C1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=eucWXdPd
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com
 [IPv6:2607:f8b0:4864:20::1332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1218809C1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:27 +0000 (UTC)
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386bd881d39so12267098eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656807; x=1799261607;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4gGuksFgDfKtJ8t++eyUutqGTMQUXWWGa9S1J+N9F7c=;
 b=eucWXdPdJoVWogWVAshCD8SX7znu0Rp6vb/4ViptwEVfQRUfBn5lYG1qPQjN7oRj6W
 /bF48t3RjFUvjulN2EJH8HHg+a22J7Vu08xvls2iN+J/wL3FMUwnn8+mkO9BGnTIUWTR
 Nd/JLmS6j4QJWb6kugXTn9G+cLFbMJsja5WEGfbF7od/Atkt8f2JsKYUXoMPJ2PBW+HM
 ftJgAWE+9vOtLpMomI4fGO8ccZvSlag2i4z24/7F0ZIuw08tTiIMyZAxbao4tSbhV55F
 OUfUrfRCtifwrlWShdlDw8XY5lMq64nbYArkzyKX/4IWF2Qni9hlYTi06RVbLAdmc3Uz
 YfuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656807; x=1799261607;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4gGuksFgDfKtJ8t++eyUutqGTMQUXWWGa9S1J+N9F7c=;
 b=R0BqQA+3eUFq4imZjzO0sYQ1/r9AUD8n5pvFSuVoRLHTNDA9m9CsFP45/QQjmfR4//
 /s+SciAt/EykBrNuN6tBEzrI8Lv9p9rltmvbH4p9fI2wXydyeByAQQRYSMaHiLEK5Cg7
 5Fu1pl07kajfl80Ea+9WPUl+iSSOfQ/CwScf6wyT+hlvXJbIxjuYrlmXKbWkdOJH63jT
 iul0TYpyFgLxKOjffahioGdB2zBrUqtvyWHb6nWNJgYw9daX47sxrhPT2OsPze2KtLe3
 LdVMc9fFjoSQPXaN7T89CFsxv2weIpHvdAQ+c3zEnu+hZsoKiMHCGEtkoXtp37iWq1Ad
 ncew==
X-Gm-Message-State: AB4q+uH07NaLXJSq2J5jimnJbFATzeGsLWZ3Z5vgh+pztKHjE4zNR4IT
 bwIezqvSVvHM0SeZ0vRM0gKvTDp5IVXJQIuABMnuxZaDLS04daUEAOiwe4s3l8VrdC5eUZQNGiN
 /GM4s
X-Gm-Gg: AZFdTZesSF58VwkGfCpt8DRT60iRYWxX5Z56JVo7eXOeMgshPO3K6ac3SAoUwE+Kbk9
 fu2/GhiS0xnsGuWzOOPrkhFAwMRQ8qVcpMyAlIOBtBVX8ImEtj3AF5E+3+jrPqL3ye3K38DuW0x
 jhWldrUX4HFFa3JGmu987APp8umwS38vNYQeogs2SoKWFpTdQD9HJlWRMuytKXWzzlDHVQhLd3v
 iJSjSHdYRZOQ6qVVMLC3OG65askkmMmxaYaykDXR5tH6CFWVNJfc8bIyeyBgq2BCrRmNtIxoFdn
 8MMeQKYRrtJPTb/rlf0fnNGl2DVemn2CI/0dvnU9cTRCoeB/EZopFdxRkk2GAjo+xO4f2bfDoZf
 rYMGII9valKGG+1cq63EXQBcJVWr2oexG1HL1/TJxK+B/Clq5yy/OrVziPLlwmelVOc1OdlY9aN
 naWFf4sT0w2CSWQIcCc8b6YElHr9wYtKNCRopMO4OYXF4plWNc1Hootd3C/VuRP5mubT1Sl8uhs
 3HGyKz2sI6KPYRjOQTaLXR3urv5rYVB8RSjA0aEdGCUAlphHNuhCWgVrRAsVts+vCtBYibvZHsu
 7SN6TIAVPOeSWu7xi8W+xlUD/q9QBzoSB/nPeKaK96r3JNR6msUxJR40X9hCg9xUqUErwKF+ljB
 oZcKYanHYouzJCRbtBxUWikkvonNyPTL93DAH8zk=
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id
 5a478bee46e88-38b278cb80amr40131705eec.19.1798656806465; 
 Wed, 30 Dec 2026 10:53:26 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:25 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 2/5] binman: x509_cert: document PKCS#11 URI support in
 keyfile
Date: Wed, 30 Dec 2026 15:52:46 -0300
Message-Id: <20261230185249.4128251-3-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
References: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 'keyfile' entry argument of an x509 certificate entry is passed
straight to 'openssl -key', which on OpenSSL 3.x resolves it through the
STORE API. Any URI the STORE API understands therefore already works,
including a PKCS#11 URI (RFC 7512) naming a key held in a hardware
security module.

Nothing in binman had to change for that, but nothing said so either.
Document the forms 'keyfile' accepts - a PEM key file on disk, a PKCS#11
URI, or a PKCS#11 URI prefixed with 'org.openssl.engine:<engine>:' for
setups which only have the older pkcs11 engine - along with the OpenSSL
configuration they need and the two ways of supplying the token PIN for
unattended signing.

PKCS#11 signing needs OpenSSL 3.x. The provider API and the
'org.openssl.engine:' STORE scheme both appeared in 3.0, and OpenSSL 4.0
removed the ENGINE API altogether [1], so the engine form is specific to
3.x while the provider form is the one to build on. OpenSSL 1.x is not
supported.

When a PIN is given both in openssl.cnf and as a pin-value attribute in
the URI, the URI wins. This was measured with SoftHSM2 on OpenSSL 3.4.1,
with both the pkcs11 provider and the pkcs11 engine.

Add testX509CertPkcs11 and testX509CertPkcs11Engine, which sign against
a SoftHSM2 token with the PIN carried in the URI, and skip cleanly when
the OpenSSL pkcs11 provider or engine is not installed. The key is
random and its file is deleted before signing, so that only the token
can provide it. Add testX509CertKeyfile too, which checks
that the 'keyfile' property is read and that the entry argument
overrides it; it uses an image description of its own rather than
x509_cert.dts, so that the file naming a nonexistent key cannot trip up
tests which just want a signed certificate.

[1] https://openssl-library.org/post/2025-12-18-remove-engines/

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 tools/binman/binman.rst                       |  57 ++++++++
 tools/binman/etype/x509_cert.py               |   4 +-
 tools/binman/ftest.py                         | 130 ++++++++++++++++++
 tools/binman/test/fit/openssl_provider.conf   |  14 ++
 .../test/security/x509_cert_keyfile.dts       |  25 ++++
 5 files changed, 229 insertions(+), 1 deletion(-)
 create mode 100644 tools/binman/test/fit/openssl_provider.conf
 create mode 100644 tools/binman/test/security/x509_cert_keyfile.dts

diff --git a/tools/binman/binman.rst b/tools/binman/binman.rst
index 3a860421a697..3b115da8f710 100644
--- a/tools/binman/binman.rst
+++ b/tools/binman/binman.rst
@@ -1543,6 +1543,63 @@ If you want to sign and replace a FIT container in place::
 which will sign the FIT container with a private key and replace it immediately
 inside your image.
 
+.. _`SigningX509Hsm`:
+
+Signing x509 certificates with a key stored in an HSM
+-----------------------------------------------------
+
+x509 certificate entries (see :ref:`etype_x509_cert`) are signed with the key
+named by their ``keyfile`` property or entry argument. Instead of a key file on
+disk, ``keyfile`` accepts a PKCS#11 URI (RFC 7512) naming a key held in a
+hardware security module, so that the private key never leaves the device::
+
+    keyfile = "pkcs11:token=mytoken;object=mykey;type=private";
+
+binman passes ``keyfile`` to ``openssl -key``, which resolves it through
+OpenSSL's STORE API. Everything else - loading the pkcs11 provider or engine
+and pointing it at the PKCS#11 module - is configured outside binman, in an
+``openssl.cnf`` file selected either by the system default
+(``/etc/ssl/openssl.cnf``) or by the ``OPENSSL_CONF`` environment variable.
+
+This requires OpenSSL 3.x; OpenSSL 1.x is not supported. Two forms of URI can
+be used:
+
+1. Provider path (recommended)::
+
+       pkcs11:token=mytoken;object=mykey;type=private
+
+   This needs the pkcs11 provider, e.g. the ``pkcs11-provider`` package on
+   Debian and Ubuntu.
+
+2. Engine path, for setups where only the older pkcs11 engine is available::
+
+       org.openssl.engine:pkcs11:pkcs11:token=mytoken;object=mykey;type=private
+
+   This needs the pkcs11 engine, e.g. the ``libengine-pkcs11-openssl`` package
+   on Debian and Ubuntu. The ``org.openssl.engine:<engine>:`` prefix routes the
+   URI to the engine through the STORE API, so that no ``-engine`` /
+   ``-keyform`` command-line flags are needed. The second ``pkcs11:`` belongs to
+   the PKCS#11 URI itself.
+
+   Note that OpenSSL 4.0 removed the ENGINE API altogether, so this form only
+   works on OpenSSL 3.x. New setups should use the provider.
+
+Unattended signing needs the token PIN. This can be supplied in
+``openssl.cnf``, under the section which activates the pkcs11 provider::
+
+    [pkcs11_provider]
+    activate = 1
+    pkcs11-module-token-pin = 1234
+
+or as a ``pin-value`` attribute in the URI itself::
+
+    keyfile = "pkcs11:token=mytoken;object=mykey;type=private?pin-value=1234";
+
+If both are given, the ``pin-value`` in the URI wins. Note that a PIN placed in
+``keyfile`` ends up on the ``openssl`` command line, where it is visible via
+``ps`` and may be recorded in build logs; keeping the PIN in ``openssl.cnf``
+avoids that.
+
 .. _`BinmanLogging`:
 
 Logging
diff --git a/tools/binman/etype/x509_cert.py b/tools/binman/etype/x509_cert.py
index 22f29415a615..d25ab4abc81d 100644
--- a/tools/binman/etype/x509_cert.py
+++ b/tools/binman/etype/x509_cert.py
@@ -19,7 +19,9 @@ class Entry_x509_cert(Entry_collection):
 
     Properties / Entry arguments:
         - content: List of phandles to entries to sign.
-        - keyfile: Filename of the PEM key file used to sign the binary.
+        - keyfile: Key used to sign the binary. This is either the filename of
+            a PEM key file on disk, or a PKCS#11 URI naming a key stored in a
+            hardware security module. See :ref:`SigningX509Hsm`.
         - cert-ca: Common Name (CN) embedded in the certificate. Used when
             generating a generic x509 certificate.
         - cert-revision-int: Integer certificate revision number. Used when
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index b2d41bb76699..9e98beb773e0 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -623,6 +623,41 @@ class TestFunctional(unittest.TestCase):
         """
         return self._DoReadFileDtb(fname, use_real_dtb)[0]
 
+    def _SetupSoftHSM(self, prefix, pin, private_key, pkey_label):
+        """Set up a SoftHSM2 token holding a private key
+
+        The token store is private to the calling test, so it does not touch
+        the host configuration. The test is skipped if softhsm2-util is
+        missing.
+
+        Args:
+            prefix (str): Prefix for the temporary files to create
+            pin (str): User PIN to set on the token
+            private_key (str): Filename of the private key to import
+            pkey_label (str): Label to give to the imported private key
+
+        Returns:
+            str: Filename of the configuration to use as SOFTHSM2_CONF
+        """
+        softhsm2_util = bintool.Bintool.create('softhsm2_util')
+        self._CheckBintool(softhsm2_util)
+
+        data = tools.read_file(self.TestFile('fit/softhsm2.conf'))
+        softhsm2_conf = self._MakeInputFile(f'{prefix}softhsm2.conf', data)
+        softhsm2_tokens_dir = self._MakeInputDir(f'{prefix}softhsm2.tokens')
+        with open(softhsm2_conf, 'a') as f:
+            f.write(f'directories.tokendir = {softhsm2_tokens_dir}\n')
+
+        with unittest.mock.patch.dict('os.environ',
+                                      {'SOFTHSM2_CONF': softhsm2_conf}):
+            softhsm2_util.run_cmd('--init-token', '--free', '--label',
+                                  'U-Boot token', '--pin', pin,
+                                  '--so-pin', '222222')
+            softhsm2_util.run_cmd('--import', private_key, '--token',
+                                  'U-Boot token', '--label', pkey_label,
+                                  '--id', '999999', '--pin', pin)
+        return softhsm2_conf
+
     @classmethod
     def _MakeInputFile(cls, fname, contents):
         """Create a new test input file, creating directories as needed
@@ -6971,6 +7006,101 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         err = stderr.getvalue()
         self.assertRegex(err, "Image 'image'.*missing bintools.*: openssl")
 
+    def testX509CertKeyfile(self):
+        """Test that the keyfile entry arg overrides the keyfile property"""
+        # The keyfile property in this image description names a file which
+        # does not exist, so signing fails when there is no entry arg
+        with self.assertRaises(ValueError) as e:
+            self._DoReadFileDtb('security/x509_cert_keyfile.dts')
+        self.assertIn('keyfile-from-dts.key', str(e.exception))
+
+        # With the entry arg present, the key it names is used instead
+        entry_args = {
+            'keyfile': self.TestFile('security/key.key'),
+        }
+        data = self._DoReadFileDtb('security/x509_cert_keyfile.dts',
+                                   entry_args=entry_args)[0]
+        self.assertEqual(U_BOOT_DATA, data[-len(U_BOOT_DATA):])
+
+    def _CheckOpensslProvider(self, provider):
+        """Skip the current test if an OpenSSL provider is missing
+
+        Args:
+            provider (str): Name of the provider, e.g. 'pkcs11'
+        """
+        openssl = bintool.Bintool.create('openssl')
+        self._CheckBintool(openssl)
+
+        # '-provider' asks OpenSSL to load the named provider, so this succeeds
+        # only when the provider module is installed, whatever OPENSSL_CONF
+        # happens to point at
+        result = openssl.run_cmd_result('list', '-providers', '-provider',
+                                        provider, raise_on_error=False)
+        if result is None or result.return_code != 0:
+            self.skipTest(f'OpenSSL {provider} provider not available')
+
+    def _CheckOpensslEngine(self, engine):
+        """Skip the current test if a key URI cannot name an OpenSSL engine
+
+        Args:
+            engine (str): ID of the engine, e.g. 'pkcs11'
+        """
+        openssl = bintool.Bintool.create('openssl')
+        self._CheckBintool(openssl)
+
+        # The org.openssl.engine: scheme needs OpenSSL 3.x, which is also the
+        # first version able to list providers
+        for args in ['list', '-providers'], ['engine', engine]:
+            result = openssl.run_cmd_result(*args, raise_on_error=False)
+            if result is None or result.return_code != 0:
+                self.skipTest(f'OpenSSL {engine} engine not available')
+
+    def _CheckX509CertPkcs11(self, prefix, conf, keyfile, pin, pkey_label):
+        """Check signing an X509 certificate with a key held in a token
+
+        Args:
+            prefix (str): Prefix for the temporary files to create
+            conf (str): OpenSSL configuration to use, in the test directory
+            keyfile (str): PKCS#11 URI to pass as the 'keyfile' entry argument
+            pin (str): User PIN to set on the token
+            pkey_label (str): Label to give to the private key in the token
+        """
+        private_key = os.path.join(self._indir, f'{prefix}key')
+        openssl = bintool.Bintool.create('openssl')
+        openssl.run_cmd('genpkey', '-algorithm', 'RSA', '-pkeyopt',
+                        'rsa_keygen_bits:2048', '-out', private_key)
+        softhsm2_conf = self._SetupSoftHSM(prefix, pin, private_key,
+                                           pkey_label)
+
+        # Make sure the private key can only be accessed through the token
+        os.remove(private_key)
+
+        with unittest.mock.patch.dict('os.environ',
+                                      {'OPENSSL_CONF': self.TestFile(conf),
+                                       'SOFTHSM2_CONF': softhsm2_conf}):
+            data = self._DoReadFileDtb('security/x509_cert.dts',
+                                       entry_args={'keyfile': keyfile})[0]
+        self.assertEqual(U_BOOT_DATA, data[-len(U_BOOT_DATA):])
+
+    def testX509CertPkcs11(self):
+        """Test X509 certificate signing with a key stored in an HSM"""
+        self._CheckOpensslProvider('pkcs11')
+        self._CheckX509CertPkcs11(
+            'testX509CertPkcs11.', 'fit/openssl_provider.conf',
+            'pkcs11:token=U-Boot%20token;object=x509_key;type=private'
+            '?pin-value=1234', '1234', 'x509_key')
+
+    def testX509CertPkcs11Engine(self):
+        """Test signing with a key in an HSM through the pkcs11 engine"""
+        self._CheckOpensslEngine('pkcs11')
+
+        # fit/openssl.conf sets another PIN, which the one in the URI overrides
+        self._CheckX509CertPkcs11(
+            'testX509CertPkcs11Engine.', 'fit/openssl.conf',
+            'org.openssl.engine:pkcs11:'
+            'pkcs11:token=U-Boot%20token;object=x509_engine_key;type=private'
+            '?pin-value=2345', '2345', 'x509_engine_key')
+
     def testPackRockchipTpl(self):
         """Test that an image with a Rockchip TPL binary can be created"""
         data = self._DoReadFile('vendor/rockchip_tpl.dts')
diff --git a/tools/binman/test/fit/openssl_provider.conf b/tools/binman/test/fit/openssl_provider.conf
new file mode 100644
index 000000000000..579452ca84c4
--- /dev/null
+++ b/tools/binman/test/fit/openssl_provider.conf
@@ -0,0 +1,14 @@
+openssl_conf = openssl_init
+
+[openssl_init]
+providers = providers_section
+
+[providers_section]
+default = default_provider
+pkcs11 = pkcs11_provider
+
+[default_provider]
+activate = 1
+
+[pkcs11_provider]
+activate = 1
diff --git a/tools/binman/test/security/x509_cert_keyfile.dts b/tools/binman/test/security/x509_cert_keyfile.dts
new file mode 100644
index 000000000000..468c6b4406b1
--- /dev/null
+++ b/tools/binman/test/security/x509_cert_keyfile.dts
@@ -0,0 +1,25 @@
+// SPDX-License-Identifier: GPL-2.0+
+
+/dts-v1/;
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+
+	binman {
+		x509-cert {
+			cert-ca = "IOT2050 Firmware Signature";
+			cert-revision-int = <0>;
+			/*
+			 * Deliberately names a file which does not exist, so
+			 * that a test can tell whether this property or the
+			 * 'keyfile' entry argument was used
+			 */
+			keyfile = "keyfile-from-dts.key";
+			content = <&u_boot>;
+		};
+
+		u_boot: u-boot {
+		};
+	};
+};
-- 
2.34.1

