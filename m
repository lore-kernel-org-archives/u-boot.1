Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8391606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 07:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uKF31b8U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyp3y4v2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1811F8096D;
	Sun, 27 Dec 2026 07:30:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qALNgr_7hFcf; Sun, 27 Dec 2026 07:30:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E709280851
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798356625;
	b=GmtTIMozXidiFEhlbvsCzFj8t3VkgUl7W2tySeIGUFtnTNXB2vc6i4+oVgNMVqBlIXrc
	 uRy3CvZd2rieFiOMXW9meLRaOWtMLgGHAzKfsZb16ssSGdglWhb2Bi7d+Y1UkTYX61AOc
	 zjfZNvMfjNOmnS4IL3nsD0XmqMukja5KBmlyIRiL+oawo1YBjCnBvkGySTjpT0NdCzgV0
	 /3N/oQ8e+FsDB/itWhYjhTUGCZvUEN6qFQ56eC5FnnnW6Erot4v3ygFGkYOr2uMjA2wJE
	 6SwlKOScGcS8zkWlgSouxXFqsXY30b+6bGYBL66QtqVuz3Vabi84wiQolCdOdFIvDQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798356625;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=d2EYWH3vEUIOk7J9V/LZUrwKbqQNI6VWb6kKesouE84=;
	b=TFPpqt5seCiYXlYvcUaSjr9AvluklMW6jGpCDk33q5KY4iX1+vI0jbf7d5Lornl04Mvh
	 vccKtBUbae4vf+azUNPf0oYsYBu0rxcsnBL1AFpaVytbIGR0hgd1tt/kftgATIpBlZ/6u
	 Zk0/FjcX2nCM6RmjgWuei5s12VB6wyekX75/aN0Kptd/+yE4HpsJBS9EMT2ueh73d/udf
	 iqdTk6R8j48sXe8sj7KW2CbN+jtzKCM5FhBdLZdnp8mtzwJijUY7OnoH83dtlmmJCmLT7
	 B4kuVDRGNZKUNbitIB36zQiYwzqloLI0tz8q3fMPNO2Lgbjl4zBsUkm44p6AX1l4AsA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798356625;
	bh=d2EYWH3vEUIOk7J9V/LZUrwKbqQNI6VWb6kKesouE84=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uKF31b8UUQV5uscOS44QHEwBssdo5WRp0jMIqavYyJPWyRNcVKn1IpN30wYnN2EGZ
	 ml680DKrPnn44qv61ZjewTVMMoYJdpidnXtnlA4iIXxQ/2DfKIqJeJkQk2uhGbpsM/
	 tMGkwMqiulRBhKSpOQ/hWhi6d7fVGqty8kIN7t65mbaBby6eByNfvg652TCwVOpCgp
	 JiEKfs+2LS7eZ7Z4BiHDy9CY0REzxLB5yy6zkIAi7zZ7fBfxz+muyfUSDV3XHm4A+k
	 vJA8cCcP5jQ4gn9KLvFTm1IF9aZO076ZxpU6lP1WiW3KlXSHTllset/9G6VvqBGfma
	 Uyql8Iz63ySoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E709280851;
	Sun, 27 Dec 2026 07:30:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C9A052A8
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:30:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B8636605EE
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9c7IwoQbBnqq for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 07:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9DEFB605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dyp3y4v2
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DEFB605EB
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 07:30:21 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-866c0001811so1229561a34.3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 23:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798356620; x=1798961420;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d2EYWH3vEUIOk7J9V/LZUrwKbqQNI6VWb6kKesouE84=;
 b=dyp3y4v2fb04I54WvlVHHg1i7WIN5pWgyI9aSYDzWI/4qK8vtrr7f26a1gNFLjxsvB
 mrvzKq0D59gxJMLKQRMWw4N3oOVIHTgKzWqB01kVJXa+Pij9S+HRlGftLGepAbTBnNXf
 pe792K8O+qk1dq0lmS1fuHtCB3KqpL63cR8FBxU1bcYPy7Y5dqwLCpyxW9xqBgyMwB/I
 27RG+5h+mDbN6TDu+zqgP7zxDKQWnCf/0AV0wBTv7+/gkUf8fVgGUGi409J04E0u81RT
 RyeVItW0EYGHz0+E2v2nEQ2E+UHAIDwl1QLxs5LCELLaHYPfpouW2ayKM5w5dKb6xnXv
 HrnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798356620; x=1798961420;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=d2EYWH3vEUIOk7J9V/LZUrwKbqQNI6VWb6kKesouE84=;
 b=vpglmIn8opqaFdKaNFIV4uK6m1wzcfqbuee+jfTiCaqfFeGjN2JFn6Wx0PjBreq0t8
 7jubSYG3pSM5kMaaTLWNK52d8nAWurwgnh9w8al5zmn6bcIC/ESNti6l4y4aQS9/tiFc
 s04NbWcjFmnwVdrqxeZLbs57K/zo4e3plmsycJghb8QirfiALyy7SoUDoMXC2P6rAFn5
 J/Yjt3dgu57q+Fw33+EXMkxM9d6K8rl8EmPJ0YlkhJapZ5N/sc0dUSyhdUMJ4LYtkWxZ
 vIME8wYKWxfTX72/xCNCeDp06kZoM2sfn7pDOUako1zLvCxv00yW6gEfJwivO5TXhurs
 ahAg==
X-Gm-Message-State: AB4q+uGmHEfHmu1Alzmwwlt8kVhLSY5RzPRvUDSivXdHN8Wpjuju5Wi6
 5ospuXgvmdGObd/lJ+iobT0kC1/1Jf9cfsHRSww6mk0QjKJhEBmjcwDO
X-Gm-Gg: AZFdTZcB2o9Wul1wKoq89ITISgnmJ/qzKGJF416mx7zN30aWQdMUytOu/Uo3fKjxUdL
 i3bROL7bQHxtEmu0cVqFG9o1koQdWLMgC0fASF722z57hoBa5YZz19WorX9BrSDTE5u2oZpIsM0
 urYHu2KRQNKOcYM+VK1DJN1rVRUdJv7490YbgQbtbba0ZSa7aeI0PYApQk4RpHpPYxxZiPX370L
 Y23ikwFTYJxUGDOtQdZ7Lq/w8wKoGI7EzOb9hm1WPsUL2j9SC9Hxx46xx8YBDDNTcCwrc8Puo+F
 /3oceCrbgS+8beUGhooF4LLDX6GwRwdwp08YF785/ShwAZt0cWAjJ3tIiCEcUwaUmNQMUYKEYHT
 rrqvL+It5pbV2Q5oUZ/0k7WM0b6yU3Tbnzu0HeuhsbGSsc0xvwluvfKB1/QAAfHZ6gLvwi5UlZI
 rewDHRhv/XJ2WnqR8r6pi8jIg8uz5wV2toZKZBUH4SRQMzQBqMKEWrP9u0F8C4hwmLAVk1s5iLh
 +m3JAd7Ps+b+ODXHyKiNV7OKBHniu88lWocf8h3riY/gtYF7TbhEQAj8L75lDdD58yUClR3iXbl
 AixBwAgqqtmeKrjj25dNbPKhon6xDSN8pTVBCh3kUa/YNApnOyOI3qpUtLS5/Fkes3ZXmEG0+3x
 gjWcgteslzlKWblNg/SxBKlfAJvhjThX1lbC62CjeOHvVq+rq/X7whssXHS2CocXTD0bi0gyDUo
 sf5s1GqF9DuIYl32lHXOdPXRwoaKZZRzOaXvThjh1QlfKQP+pYc7hLu0FRrQDfDoxwUqKmm1pnq
 rIe
X-Received: by 2002:a05:6820:209:b0:72f:5928:e2f4 with SMTP id
 006d021491bc7-73abd9df85fmr13087639eaf.2.1798356620090; 
 Sat, 26 Dec 2026 23:30:20 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e683e6f57sm18346565eaf.6.2026.12.26.23.30.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 23:30:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 27 Dec 2026 00:28:30 -0700
Subject: [PATCH v2] lib: ecdsa: prefer .key files when signing with a key
 directory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-submit-ecdsa-key-extension-v2-v2-1-fa422dc0f48c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQ6CMBBEf4X07JK2gBhP/ofxsLYLLFIwbSUYw
 r9bNDFzesnMm1UE8kxBnLNVeJo58DQm0IdMmA7HloBtYqGlPiqtawivu+MIZGxAeNAbaIk07jO
 YNaCUJRYNUWG1SI6np4aXr/96+3ES9GTiLt0bjZ8cxM4T/n9kLQutSimrvDiplAoU9Ogo5B0PA
 6O36tI65CE3kxPb9gFRzq9JxgAAAA==
X-Change-ID: 20261227-submit-ecdsa-key-extension-v2-a004a3fee3d2
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>, 
 Lucas Dietrich <ld.adecy@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Ludwig Nussel <ludwig.nussel@siemens.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Binman looks for <key-name-hint>.key to locate the signing key
directory. With ECDSA, mkimage -k looks only for a .pem file in that
directory, so it can skip signing even when binman found the key.

Look for .key first, as RSA does. Since commit eb22759e2be9 ("lib/ecdsa:
Use the 'keydir' argument from mkimage if appropriate"), ECDSA users
have been able to sign with .pem files. Keep accepting those when the
.key file is missing. If both are present, .key takes precedence. Use
-G to select a specific key file instead.

Propagate other open errors so an unreadable .key file neither selects
a different key nor gets treated as a missing optional key.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Fall back to .pem only if .key is absent and explain the precedence.
- Document key lookup and test legacy, preferred and invalid keys.
- Link to v1: https://patch.msgid.link/20260703214005.3818185-1-james.hilliard1@gmail.com
---
 doc/mkimage.1                   |  5 +++++
 doc/usage/fit/signature.rst     | 14 ++++++--------
 lib/ecdsa/ecdsa-libcrypto.c     | 31 ++++++++++++++++++++-----------
 test/py/tests/test_fit_ecdsa.py | 25 +++++++++++++++++++++++++
 4 files changed, 56 insertions(+), 19 deletions(-)

diff --git a/doc/mkimage.1 b/doc/mkimage.1
index 9a2d07cee75..6a97a6f9fca 100644
--- a/doc/mkimage.1
+++ b/doc/mkimage.1
@@ -392,6 +392,11 @@ necessary when embedding it into another device tree using
 .BR \-K .
 .I name
 is the value of the signature node's \(oqkey-name-hint\(cq property.
+For ECDSA, if
+.IR name .key
+does not exist,
+.IR name .pem
+is used for compatibility.
 .
 .TP
 .BI \-G " key-file"
diff --git a/doc/usage/fit/signature.rst b/doc/usage/fit/signature.rst
index 4c43b1999ba..e03e2f7f34f 100644
--- a/doc/usage/fit/signature.rst
+++ b/doc/usage/fit/signature.rst
@@ -501,14 +501,12 @@ Please see :doc:`verified-boot` for more information::
 Software signing: keydir vs keyfile
 -----------------------------------
 
-In the simplest case, signing is done by giving mkimage the 'keyfile'. This is
-the path to a file containing the signing key.
-
-The alternative is to pass the 'keydir' argument. In this case the filename of
-the key is derived from the 'keydir' and the "key-name-hint" property in the
-FIT. In this case the "key-name-hint" property is mandatory, and the key must
-exist in "<keydir>/<key-name-hint>.<ext>" Here the extension "ext" is
-specific to the signing algorithm.
+Use ``mkimage -G <keyfile>`` to specify the signing key file directly.
+
+With ``mkimage -k <keydir>``, the signature node must have a ``key-name-hint``
+property. For RSA and ECDSA, mkimage looks for
+``<keydir>/<key-name-hint>.key``. For compatibility, ECDSA also accepts
+``<keydir>/<key-name-hint>.pem`` if the ``.key`` file is missing.
 
 
 Hardware Signing with PKCS#11 or with HSM
diff --git a/lib/ecdsa/ecdsa-libcrypto.c b/lib/ecdsa/ecdsa-libcrypto.c
index 26fe24b8fbc..39cc4f15cff 100644
--- a/lib/ecdsa/ecdsa-libcrypto.c
+++ b/lib/ecdsa/ecdsa-libcrypto.c
@@ -8,12 +8,7 @@
  * Deviations from behavior of RSA equivalent:
  *  - Verification uses private key. This is not technically required, but a
  *    limitation on how clumsy the openssl API is to use.
- *  - Handling of keys and key paths:
- *    - The '-K' key directory option must contain path to the key file,
- *      instead of the key directory.
- *    - No assumptions are made about the file extension of the key
- *    - The 'key-name-hint' property is only used for naming devicetree nodes,
- *      but is not used for looking up keys on the filesystem.
+ *  - Key directories also accept <key-name-hint>.pem for compatibility.
  *
  * Copyright (c) 2020,2021, Alexandru Gagniuc <mr.nuke.me@gmail.com>
  */
@@ -306,8 +301,12 @@ static int read_key(struct signer *ctx, const char *key_name)
 	const char *key_pass;
 
 	if (!f) {
-		fprintf(stderr, "Can not get key file '%s'\n", key_name);
-		return -ENOENT;
+		int err = errno;
+
+		if (err != ENOENT)
+			fprintf(stderr, "Cannot open key file '%s': %s\n",
+				key_name, strerror(err));
+		return -err;
 	}
 
 	key_pass = getenv("MKIMAGE_SIGN_PASSWORD");
@@ -412,20 +411,30 @@ static int prepare_ctx(struct signer *ctx, const struct image_sign_info *info)
 	if (info->fdt_blob) {
 		return load_key_from_fdt(ctx, info);
 	} else if (info->keyfile) {
-		snprintf(kname,  sizeof(kname), "%s", info->keyfile);
+		ret = snprintf(kname, sizeof(kname), "%s", info->keyfile);
 	} else if (info->keydir && info->keyname) {
-		snprintf(kname, sizeof(kname), "%s/%s.pem", info->keydir,
-			 info->keyname);
+		ret = snprintf(kname, sizeof(kname), "%s/%s.key", info->keydir,
+			       info->keyname);
 	} else {
 		fprintf(stderr, "keyfile, keyname, or key-name-hint missing\n");
 		return -EINVAL;
 	}
+	if (ret < 0 || ret >= sizeof(kname))
+		return -ENAMETOOLONG;
 
 	ret = alloc_ctx(ctx, info);
 	if (ret)
 		return ret;
 
 	ret = read_key(ctx, kname);
+	if (ret == -ENOENT && !info->keyfile) {
+		/* Older versions of mkimage used .pem instead of .key. */
+		snprintf(kname, sizeof(kname), "%s/%s.pem", info->keydir,
+			 info->keyname);
+		ret = read_key(ctx, kname);
+	}
+	if (ret == -ENOENT)
+		fprintf(stderr, "Cannot find key file '%s'\n", kname);
 	if (ret)
 		return ret;
 
diff --git a/test/py/tests/test_fit_ecdsa.py b/test/py/tests/test_fit_ecdsa.py
index e59390374af..77aa549a596 100644
--- a/test/py/tests/test_fit_ecdsa.py
+++ b/test/py/tests/test_fit_ecdsa.py
@@ -67,6 +67,31 @@ class SignableFitImage(object):
             verifier.verify(sha, bytes(raw_sig))
 
 
+@pytest.mark.buildconfigspec('fit_signature')
+@pytest.mark.requiredtool('fdtget')
+def test_fit_ecdsa_keydir(ubman, tmp_path):
+    """Prefer dev.key, but keep signing with dev.pem if dev.key is absent."""
+    mkimage = ubman.config.build_dir + '/tools/mkimage'
+    image = tmp_path / 'kernel.bin'
+    image.write_bytes(b'test kernel')
+    fit_file = str(tmp_path / 'test.fit')
+    cmd = [mkimage, '-f', 'auto', '-g', 'dev', '-o', 'sha256,ecdsa256',
+           '-k', str(tmp_path), '-d', str(image), fit_file]
+
+    # Leave the first key in place to verify which one mkimage uses.
+    for name in ('dev.pem', 'dev.key'):
+        key = ECC.generate(curve='prime256v1')
+        (tmp_path / name).write_text(key.export_key(format='PEM'))
+        utils.run_and_log(ubman, cmd)
+        fit = SignableFitImage(ubman, fit_file)
+        assert fit.find_signable_image_nodes()
+        fit.check_signatures(key)
+
+    # A broken dev.key must not silently select a different signing key.
+    (tmp_path / 'dev.key').write_text('not a key')
+    utils.run_and_log_expect_exception(ubman, cmd, 1, 'Can not read key')
+
+
 @pytest.mark.buildconfigspec('fit_signature')
 @pytest.mark.requiredtool('dtc')
 @pytest.mark.requiredtool('fdtget')

---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20261227-submit-ecdsa-key-extension-v2-a004a3fee3d2

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

