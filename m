Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C726606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p8Kvnk2W;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j1ZzYpI9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27EB0405E9;
	Wed, 30 Dec 2026 18:53:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2CECL24HnG_l; Wed, 30 Dec 2026 18:53:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D2F8640595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656819;
	b=h5GMfLyJ/TQiimOwb6ZHC6NTCDnSohkeAVmPlezT8Kfy4m4F1ugWxd7hmIKq/cY6Vufy
	 rBz3iPKcl9kgaPNrhoqXJWb0oDCg81VC+w1ApX9oRYF8C+iUNJq83rIP72ZZQNLcL9TQT
	 pciY0nqfpClpe5E+uRVVM+Boi9AxhzOFtnPAVddnNsWi666cMv4hyReyQB6a/YLwVeNqr
	 /cPOuoAuDthvfjIebk1N5MfI7l2c2RBlyhS1sB4mO00I4Tfcdxuq56fXx/lwPOgm59Dhv
	 qiTEzi1YWrd8OWorHuQTNsT8kLEPRvfqGUMXUk24LeThzA1sLCKdXnsYva14seDJw5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Zkt/QhsSWRICkshWUCFAxHHKnmuR1BeW4fWhshKJVWg=;
	b=hU6geRmTMaJqr5FThgZPLUorOt8yXiWaCW+i0VKhStPEqrCknUIoSGY0gKVt7v3JOyqZ
	 9fuFU8kY1wjPPIGEJio8sylYL0zAeVKMOdDYhQXzXGtY0IcyUdWJuQEbqBsJ8zyNjxV7J
	 u4llPcQozZ55xi1uXQtiQhZ9RcL/Btjv2f3b6VbOrnQw8+eCOGmq0UTFsfEFOhADwOH0C
	 fWXkMK3EN06e5yANWmNqhJdul1lrS6YGk2vXVITFRjWmbkirT2iZDkd58rUx5J33M16Fv
	 sohtQeBlU1MFXg6l7YRvVwJ2rGTowmbnQNW2mHb4yjBbUNkTxDV4ONm+DzfmyPl6cSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656819;
	bh=Zkt/QhsSWRICkshWUCFAxHHKnmuR1BeW4fWhshKJVWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p8Kvnk2WxCz3kcBt/BqidolsGUoqPjZ8rnsHn669r6eJtF0b8CtdEZyeysAGLTeD9
	 SDR/MISEV1QOik+myXCX17O+wJOwqhCLwLtkfIJW2Beo+Uk3b33U9hQYTOrHu2ILnQ
	 wt/7B5ugWmeJB/m4q8F1zEpz7FbfCH4Ady4DzEI73+UxnPQI4+/Ww/p8CjHm1vF0xD
	 5yLZNa4xAB/pN91PNrP1zB1GtMxqVuDpDthZ6W7/9WhIRaUsF1y02lHKFH78UYnb0y
	 FRzbeFKk06I7Sg4uTOyZ9Fd8XeWaQOmXs8T89ofwVUGdOsXuw1muB9vbbi0EUIExcE
	 S6qa5Cin+Nhiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2F8640595;
	Wed, 30 Dec 2026 18:53:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D624ED32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C8298606D9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lzk2Jk2S5FjE for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AA87B606CE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=j1ZzYpI9
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com
 [IPv6:2607:f8b0:4864:20::1329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA87B606CE
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:34 +0000 (UTC)
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso8951176eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656813; x=1799261613;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zkt/QhsSWRICkshWUCFAxHHKnmuR1BeW4fWhshKJVWg=;
 b=j1ZzYpI927Xzye+KVcEdDYLdoXBCFJ3GdmKeH7+opS4/RD1FoGVnNLT0o0yMW4Cpu5
 3w8xId3HTjiJzYh5q6NBeetxrBvAyUYxbqDzpRqXxzwWSdii8nEHGpOqpnUxcQjtO+kp
 qkWZIogj16VGi3R18kJoqoq5rDC9NRrbM4lLqfXKfT0a1pB747pH+7urQkhj8clCDBgD
 odiZ5/XFJBRIaoHueQ6YcE/EuuJK2iETUI+4XP0sIeokod5gPe0/n5Uofs7uGRlmPEF2
 myaOEc+sRpEG9aZ3NUCrC0mwRv+dHNvtqo2cVWeEIPqLDCfJE+vZ9pMxq+wp1h1gDQgQ
 0G+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656813; x=1799261613;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zkt/QhsSWRICkshWUCFAxHHKnmuR1BeW4fWhshKJVWg=;
 b=STHyQxkALbGa+EKc36KiY0GcD+gV6gpjbfyWZuRgHbgsvsrfgeVlmnTTQoFiAOEsTt
 5k1L0SijFji6jIke+xke9BHE0r6qcf/j1+8IuPEK+PhdGL+ECMI11IxmlFFDhgIiD81b
 E+JmvUIlA33AUEu1tUISM8rvbMZL43a9S48DJ1JIb9szbU2KNHW80/X46Tx1SwPEshgW
 JKkVbAbbgJ9JU6hD9q8qGo1VuFjlkEVAeHbRxmOyvKC0n+idj5j9eW8zNCVz4JR09N3a
 2SWpSZ16gZTsPlWPK8BIUc6Sbs7HMxSp/Q5NyaPuQMiEm2qx+09KORHNOnpCwY2lZMsH
 Zpyg==
X-Gm-Message-State: AB4q+uG0Wyxg8ZfoDXfzftdzrF6YXwht3lUaBkNhym0g4F93s1/Chv6F
 QkZs/F93DpoD4XokchnwhqdC1+ywbHWPXBKFkbWRkjFUiODZIyddBgbkJ1EwXfcKdk/ri60uJeB
 9rQP3
X-Gm-Gg: AZFdTZfSYFfZm6a9BAbDoVeecXBlF+KR7ZaRO98qvY+44ZfYc3TL2z4ETBCFCQTFss3
 HXEl6uZwDzpN6t3dmV1D/8v/hZNP1PJqSs1YrcL1ZhbfDLvQcU70iC4XNltz5wzFvmFPpSvCda+
 Ojc+mhILkcKQTD+3re2vbbckfmZyK+sXHKu4y54MZS6YuFHZOnvUSvC+RwMGVMQ/0JWOyMIzeDW
 iOA6Yex9DJjxWaaJqPGZoH5GmE7sYmPhcqOVoDkmgF58GAbSv2AaaGFkryPi2vhlzQxOXyKtMI4
 Ne9f7tVEVuIxvr9Q4WVELZJ72X48+Xe9IqJ59nAWSG3dGeyMlkltf8sQnCcNiWG+1KCyu+SWoEZ
 XL8i7L9N3ATQOljJA84+8nPcIleBKLFlpeyHROZbxfudkFmTJ1xDCUrU0xf8vLCA32zsqFwRvfb
 CDxnknqxS43YEiNfiKlpQn32e9TvivrRSYCGu/H5mGNH6ZSuCEj3MX/d68zl5wGQb1//bTUELv5
 LoWjVevjvm7JMrPv2yV5+zPW1AGqXyc4BlZ/ZX9wjmTAw4JTH3wHA2bsnEs/HSRRloQmbjZe0mf
 /i6+y8gYDnluPneG//4ccFrcZxro0PMt31JBKrHPOu7ArpknJ+FYx/nJ0VdINzGFlujtjYuSvGt
 BTdNkgoUKi3wA3fk69A==
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id
 5a478bee46e88-38b142f9cd2mr37878841eec.0.1798656813384; 
 Wed, 30 Dec 2026 10:53:33 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:32 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 4/5] binman: x509_cert: support PKCS11_PIN environment
 variable
Date: Wed, 30 Dec 2026 15:52:48 -0300
Message-Id: <20261230185249.4128251-5-sergio.prado@e-labworks.com>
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

Signing an x509 certificate entry with a key held in an HSM needs the
token PIN. It can be put in openssl.cnf via pkcs11-module-token-pin, or
in the PKCS#11 URI itself as a pin-value attribute, but both mean writing
the PIN into a file which is part of the build. That is not
user-friendly in CI, where the PIN typically arrives as a secret in the
environment.

Read the PIN from the PKCS11_PIN environment variable and append it to
the URI as a percent-encoded pin-value attribute, as described by RFC
7512. The rewritten URI, not the original, is what reaches
'openssl -key'.

PKCS11_PIN is a fallback. A URI which already has a pin-value or a
pin-source attribute is passed through untouched, since the PIN named by
the URI is the one OpenSSL uses; appending a second pin-value would
silently override it, as the last occurrence wins.

Note that PKCS11_PIN keeps the PIN out of the build files but not off the
openssl command line, where it is visible via 'ps' and may be recorded in
build logs. Configuring the PIN in openssl.cnf remains the option which
avoids that, and this is documented alongside the variable.

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 tools/binman/binman.rst         |  11 +++
 tools/binman/etype/x509_cert.py |  31 +++++++++
 tools/binman/ftest.py           | 118 +++++++++++++++++++++++++++++++-
 3 files changed, 158 insertions(+), 2 deletions(-)

diff --git a/tools/binman/binman.rst b/tools/binman/binman.rst
index 3b115da8f710..da7f3a2cb627 100644
--- a/tools/binman/binman.rst
+++ b/tools/binman/binman.rst
@@ -1600,6 +1600,17 @@ If both are given, the ``pin-value`` in the URI wins. Note that a PIN placed in
 ``ps`` and may be recorded in build logs; keeping the PIN in ``openssl.cnf``
 avoids that.
 
+As a third option, binman reads the PIN from the ``PKCS11_PIN`` environment
+variable and appends it to the URI as a ``pin-value`` attribute, so that the
+PIN does not have to be written into either file::
+
+    PKCS11_PIN=1234 binman build ...
+
+``PKCS11_PIN`` is a fallback only: a URI which already has a ``pin-value`` or
+``pin-source`` attribute is passed through untouched. It keeps the PIN out of
+the build files, but not off the ``openssl`` command line - for that, use
+``openssl.cnf``.
+
 .. _`BinmanLogging`:
 
 Logging
diff --git a/tools/binman/etype/x509_cert.py b/tools/binman/etype/x509_cert.py
index d25ab4abc81d..77c14fbdb8fa 100644
--- a/tools/binman/etype/x509_cert.py
+++ b/tools/binman/etype/x509_cert.py
@@ -7,6 +7,7 @@
 
 from collections import OrderedDict
 import os
+import urllib.parse
 
 from binman.entry import EntryArg
 from binman.etype.collection import Entry_collection
@@ -72,6 +73,9 @@ class Entry_x509_cert(Entry_collection):
         self._cert_rev = fdt_util.GetInt(self._node, 'cert-revision-int', 0)
         self.key_fname = self.GetEntryArgsOrProps([
             EntryArg('keyfile', str)], required=True)[0]
+        if self.key_fname.startswith(('pkcs11:', 'org.openssl.engine:pkcs11:')):
+            self.key_fname = self._add_pkcs11_pin(self.key_fname,
+                                                  os.environ.get('PKCS11_PIN'))
         self.sw_rev = fdt_util.GetInt(self._node, 'sw-rev', 1)
 
     def GetCertificate(self, required, type='generic'):
@@ -182,3 +186,30 @@ class Entry_x509_cert(Entry_collection):
     def AddBintools(self, btools):
         super().AddBintools(btools)
         self.openssl = self.AddBintool(btools, 'openssl')
+
+    @staticmethod
+    def _add_pkcs11_pin(uri, pin):
+        """Add a PIN to a PKCS#11 URI, so that signing runs unattended
+
+        Appends a 'pin-value' attribute holding the PIN, percent-encoded as
+        required by RFC 7512. A URI which already says where its PIN comes
+        from is left alone, since that takes precedence over the PIN passed
+        here.
+
+        Args:
+            uri (str): PKCS#11 URI naming the signing key
+            pin (str): PIN to add, or None if there is none
+
+        Returns:
+            str: Value to pass to 'openssl -key'
+        """
+        if not pin:
+            return uri
+
+        # Only the query component can hold pin-value / pin-source
+        query = uri.partition('?')[2]
+        if 'pin-value=' in query or 'pin-source=' in query:
+            return uri
+
+        sep = '&' if query else '?'
+        return f'{uri}{sep}pin-value={urllib.parse.quote(pin, safe="")}'
diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 9e98beb773e0..6969326a58ce 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -36,6 +36,7 @@ from dtoc import fdt_util
 from binman.etype import fdtmap
 from binman.etype import image_header
 from binman.etype import nxp_imx93cst
+from binman.etype.x509_cert import Entry_x509_cert
 from binman.image import Image
 from u_boot_pylib import command
 from u_boot_pylib import terminal
@@ -7055,7 +7056,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             if result is None or result.return_code != 0:
                 self.skipTest(f'OpenSSL {engine} engine not available')
 
-    def _CheckX509CertPkcs11(self, prefix, conf, keyfile, pin, pkey_label):
+    def _CheckX509CertPkcs11(self, prefix, conf, keyfile, pin, pkey_label,
+                             env=None):
         """Check signing an X509 certificate with a key held in a token
 
         Args:
@@ -7064,6 +7066,7 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             keyfile (str): PKCS#11 URI to pass as the 'keyfile' entry argument
             pin (str): User PIN to set on the token
             pkey_label (str): Label to give to the private key in the token
+            env (dict): Extra environment variables to set while signing
         """
         private_key = os.path.join(self._indir, f'{prefix}key')
         openssl = bintool.Bintool.create('openssl')
@@ -7077,7 +7080,8 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
 
         with unittest.mock.patch.dict('os.environ',
                                       {'OPENSSL_CONF': self.TestFile(conf),
-                                       'SOFTHSM2_CONF': softhsm2_conf}):
+                                       'SOFTHSM2_CONF': softhsm2_conf,
+                                       **(env or {})}):
             data = self._DoReadFileDtb('security/x509_cert.dts',
                                        entry_args={'keyfile': keyfile})[0]
         self.assertEqual(U_BOOT_DATA, data[-len(U_BOOT_DATA):])
@@ -7101,6 +7105,116 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
             'pkcs11:token=U-Boot%20token;object=x509_engine_key;type=private'
             '?pin-value=2345', '2345', 'x509_engine_key')
 
+    def testX509CertPkcs11Pin(self):
+        """Test signing with a key in an HSM, with the PIN from PKCS11_PIN"""
+        self._CheckOpensslProvider('pkcs11')
+        self._CheckX509CertPkcs11(
+            'testX509CertPkcs11Pin.', 'fit/openssl_provider.conf',
+            'pkcs11:token=U-Boot%20token;object=x509_pin_key;type=private',
+            '3456', 'x509_pin_key', env={'PKCS11_PIN': '3456'})
+
+    def testX509CertPkcs11PinEngineSign(self):
+        """Test signing through the pkcs11 engine, with PKCS11_PIN"""
+        self._CheckOpensslEngine('pkcs11')
+        self._CheckX509CertPkcs11(
+            'testX509CertPkcs11PinEngineSign.', 'fit/openssl.conf',
+            'org.openssl.engine:pkcs11:'
+            'pkcs11:token=U-Boot%20token;object=x509_pin_engine_key;'
+            'type=private', '4567', 'x509_pin_engine_key',
+            env={'PKCS11_PIN': '4567'})
+
+    def testX509CertPkcs11PinEngine(self):
+        """Test PKCS11_PIN with an engine-prefixed PKCS#11 URI"""
+        uri = ('org.openssl.engine:pkcs11:pkcs11:token=mytoken;'
+               'object=mykey;type=private')
+        entry_args = {
+            'keyfile': uri,
+        }
+
+        # openssl is forced missing so that this needs no pkcs11 engine to be
+        # installed; what matters is the keyfile it would have been given
+        with unittest.mock.patch.dict('os.environ', {'PKCS11_PIN': '1234'}):
+            with terminal.capture():
+                self._DoTestFile('security/x509_cert.dts',
+                                 force_missing_bintools='openssl',
+                                 entry_args=entry_args)
+        entry = control.images['image'].GetEntries()['x509-cert']
+        self.assertEqual(f'{uri}?pin-value=1234', entry.key_fname)
+
+    def testX509CertPkcs11PinNotUri(self):
+        """Test PKCS11_PIN is ignored when keyfile is not a PKCS#11 URI"""
+        # A path which merely contains 'pkcs11:' is not a URI, so it must
+        # reach openssl untouched
+        keyfile = '/keys/pkcs11:key'
+        entry_args = {
+            'keyfile': keyfile,
+        }
+        with unittest.mock.patch.dict('os.environ', {'PKCS11_PIN': '1234'}):
+            with terminal.capture():
+                self._DoTestFile('security/x509_cert.dts',
+                                 force_missing_bintools='openssl',
+                                 entry_args=entry_args)
+        entry = control.images['image'].GetEntries()['x509-cert']
+        self.assertEqual(keyfile, entry.key_fname)
+
+    def testX509CertPkcs11PinSubclass(self):
+        """Test PKCS11_PIN reaches the TI K3 x509 certificate subclasses"""
+        uri = 'pkcs11:token=mytoken;object=mykey;type=private'
+        entry_args = {
+            'keyfile': uri,
+        }
+
+        # These read 'keyfile' through Entry_x509_cert.ReadNode(), so the PIN
+        # must survive into the entry they build
+        for dts, name in [('vendor/ti_secure.dts', 'ti-secure'),
+                          ('vendor/ti_secure_rom.dts', 'ti-secure-rom')]:
+            with unittest.mock.patch.dict('os.environ',
+                                          {'PKCS11_PIN': '1234'}):
+                with terminal.capture():
+                    self._DoTestFile(dts, force_missing_bintools='openssl',
+                                     entry_args=entry_args)
+            entry = control.images['image'].GetEntries()[name]
+            self.assertEqual(f'{uri}?pin-value=1234', entry.key_fname)
+
+    def testX509CertAddPkcs11Pin(self):
+        """Test adding a PIN to a PKCS#11 URI"""
+        uri = 'pkcs11:token=t;object=o;type=private'
+
+        # No PIN to add, so the keyfile is unchanged
+        self.assertEqual(uri, Entry_x509_cert._add_pkcs11_pin(uri, None))
+        self.assertEqual(uri, Entry_x509_cert._add_pkcs11_pin(uri, ''))
+
+        # PKCS#11 URI, in both the provider and the engine form
+        self.assertEqual(f'{uri}?pin-value=1234',
+                         Entry_x509_cert._add_pkcs11_pin(uri, '1234'))
+        engine_uri = f'org.openssl.engine:pkcs11:{uri}'
+        self.assertEqual(f'{engine_uri}?pin-value=1234',
+                         Entry_x509_cert._add_pkcs11_pin(engine_uri, '1234'))
+
+        # URI which already has a query component, so '&' separates the PIN
+        self.assertEqual(
+            f'{uri}?module-name=softhsm2&pin-value=1234',
+            Entry_x509_cert._add_pkcs11_pin(f'{uri}?module-name=softhsm2',
+                                            '1234'))
+
+        # URI which already says where its PIN comes from, so it takes
+        # precedence and the keyfile is unchanged
+        self.assertEqual(
+            f'{uri}?pin-value=5678',
+            Entry_x509_cert._add_pkcs11_pin(f'{uri}?pin-value=5678', '1234'))
+        self.assertEqual(
+            f'{uri}?pin-source=file:/etc/pin',
+            Entry_x509_cert._add_pkcs11_pin(f'{uri}?pin-source=file:/etc/pin',
+                                            '1234'))
+
+        # PIN percent-encoded as required by RFC 7512
+        self.assertEqual(f'{uri}?pin-value=a%26b%3Fc%3Dd',
+                         Entry_x509_cert._add_pkcs11_pin(uri, 'a&b?c=d'))
+        self.assertEqual(f'{uri}?pin-value=a%20b%2Bc',
+                         Entry_x509_cert._add_pkcs11_pin(uri, 'a b+c'))
+        self.assertEqual(f'{uri}?pin-value=a%2Fb',
+                         Entry_x509_cert._add_pkcs11_pin(uri, 'a/b'))
+
     def testPackRockchipTpl(self):
         """Test that an image with a Rockchip TPL binary can be created"""
         data = self._DoReadFile('vendor/rockchip_tpl.dts')
-- 
2.34.1

