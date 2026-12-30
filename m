Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93566606A685
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DR0Tf0U0;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kFe9nMEU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72E87606CE;
	Wed, 30 Dec 2026 18:53:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQ4zcAtKy496; Wed, 30 Dec 2026 18:53:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B4233606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656823;
	b=Gg4KMmOArnv5st7VqgldPAcLtppco65vRHsn0P8/5ukYOaKXAhqB2Rb1IIL7xUntJCBj
	 ngD39udK3rS6bN+psE2x5UPbCN8f7jm7Ehv62p6akUUJE6UuZ38tZeMBq9h/ME1YPsKmN
	 IbESqQZs+NTNQpFeZMZRSC2bbJXOljh8zb6rXUyjYhWrYNqXpKUQPF+OwRswZbxPRhIbR
	 K4eRBPIixv0bZQscGnacX/kOEMvnSIl6KAcL0ICEC3CQY+TYDwQFabY7/+YFSjoGjFjly
	 KrsJe8bfGezmcZFmzItd/+I6BONdn7uu7+1kRIKyr5g4EsLMndmUGemsPE4nYSV0F8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ArBcY2bZeRtWZK84ccEKVASh+WVdx8obTniQygL0YM4=;
	b=svA8Z5qv/B3U1s22vMm9uoW3BZMQRPdtnxFGGOGf21zqFpr0UsPLj8lAeiyJp5gXi/fx
	 XZl/JApJamMfaRrUJwkFDe860FvLoMlDe8pgxYgsM3J/gvfk3mkS+wYQur+mW57qR5v9C
	 4A02VukaKpaPAwilSYPfql375l5mfZV6eVAxOlpihIc1jMVFyl7oCXscWkKVBjNiKKx/U
	 6zq08D//XLTqAGDAmRh3uBhE2lxcs9LzTOOeVfW9sVUTg9C5+erzSSeaOpcat8aJXXiLh
	 U1Fx31sScWxQYMFiVh7UuZ/53lpeFHufBdT25wvZPsV0ON29ZA7BWBiDQGgB1tfG2dw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656823;
	bh=ArBcY2bZeRtWZK84ccEKVASh+WVdx8obTniQygL0YM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DR0Tf0U01hh1NW7lgwxuA5U4+1Lu0TBVl6tpfbPQOuntvtJmSARqwwm+AAvTNcFr6
	 9rStk33+sQZLr86tp+q1g2tE1LDZ469MAtqfisyqbiTE9h5P7/oE6kz7yxqDsLmk41
	 FtiEWpS+j6km5MF8F7vAq4eoXPtgusUDQKYngVDKYykoK/5rN3UQ6V/6AYU+EToibY
	 s3adI+PzUIK1ydJCX4gSBo9YUYiMrsGwrC6AZnSeWl9KW+LR2Wa1wEyqTOeYSMlrWf
	 hb2cNu0Gu19x3L2DemeCaTJfe5kN3Xjm1htWY/gHBR08sN6Jv0yLt7Vkq9TNgFavdB
	 EWFrkrrhwGUgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4233606D9;
	Wed, 30 Dec 2026 18:53:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C18DED3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A74CE80B21
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PSuzttTpQmu1 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EBFDC80AE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=kFe9nMEU
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBFDC80AE7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:37 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33fb4680717so14786003eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656817; x=1799261617;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ArBcY2bZeRtWZK84ccEKVASh+WVdx8obTniQygL0YM4=;
 b=kFe9nMEUXYor8yVRGOj8JOtuWqoTtjsBZaEHP346y31sEnPnna5Ot16ztx82fxMidz
 oQM3Rm28I0kAPCj7ux/oahhPqFvicVgtUZIIXl80v36zn3VY8fGiyhJDuwh/HYzHj9ds
 AfNE4PjQaatysmsH5P2RXyHPBm+LPG3E9EE1Yb1xI2MXj26X3k766LY76+Mp4cpBVSLr
 +pJIsqdigbKu62xj+957I5UU/wGaVCRf1E+P5n1aw75UqS4w4DEFvw96s6azungf8ecg
 XVQKhyKTBlveJlSy6mzWHHkWYO5d/HJE6I7LqrktBMtuLXcpNfDlGwR/hy+mm5NerNCp
 hM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656817; x=1799261617;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ArBcY2bZeRtWZK84ccEKVASh+WVdx8obTniQygL0YM4=;
 b=XjD1V6GBg1HT4pjLEEd86gm3K4j/UQHickl1T3xKXkvx8BxFZoKnhHUjVHmy0Ku0dk
 R1Po5Lk/0ufo12sHHufB5HLSOSksH9Jscl1AXAuR+iU5sscCRdgl855kz6rdUPKUObXX
 q2C+MxOKXPB1CBdQt5RWLrTBjdXoNn9Uy0Yg+yIrzlQGOhxr+eKEHMjbNMTvhwKWRD2q
 emcDumy0tTYxzU2ZJ6htHQn/V+Nii0nzT0rLKY8c612pGZS7TrjI1jebvFjtGgsav8cc
 yQvsjlJaqFhBT+yPn61vi9htp33Q5lJntAEcUOqOZlf+XpUoTCIfp6pJ4CzkhkbeLXCk
 fZTQ==
X-Gm-Message-State: AB4q+uHETQqmaMp7YJYQ2wEFyuIPYHytPltO2G5NE36lFMnjKx0B9LYU
 GXEJwGju59LqterpUlylaxLzIDRrT8gIgk9KMQd9L3EZdSAfwDgYVwsIo9JZEmGHaZYnOHRpWY6
 HLilG
X-Gm-Gg: AZFdTZdsuQgqR6LFOYNZCfoVvD97DqAVSMNjcqA+bzrpjpg+AvgUG69573iRZfsHCKo
 krhcuXLS06pIpSWSz1JVc9xwuSNv6CoUiG7XYUEk5GoF22YW7Hm3IZU6t3/BRc5dxF0qWhobNNP
 NcqlragaVNonEn0kroUf7rQljHWbIQ2bpUC7t1R5hEvTSqWL1fJZjdsUyYzOKzXPeIeFK/2COmC
 K5DmOGulVkVZb3TaxoWvMT5HHnT15x2ZypLW6lFH2M9ZmWbOSKWxFKAUZMcoU8oPCmDDsAe/jc2
 cv5LV05IPSo6siyhZOzbBEj8ZPxWvYA7SDZWQQPRuo6IOpHhJaF0BVVLZzqe3n/1dMTCt4PtDCZ
 69TYtTsbaVhpo9F8tv6ls8InOuxQUb9Fd7NPvT8kQOdPtTzvLzbc0yeK93GhEgnAj6ZXdo61JbL
 U723pCAw0pM71okKIyjbh8WNSGV3SoZba4QeKtX+GMYiOm8Rd8dqVUk7BblbVN4xwg3qrYSk7p2
 +NbPAII+mwJDuj7n86azAmbX/Iw21pSgzdfPNuyYWC+sfw0WuzvFw/28Nt9FqvW1r75O3abcC6f
 dVjocR6MZTwYOyCKE8uKd2ORPY0BrpNLg1ssRv2DotmHopAGr2q+JbncMPMzT/Iic6k8E9RoXAF
 Jbt5x7oz9JNaWJ4ZnpA==
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id
 5a478bee46e88-38b2790fdcemr41558525eec.16.1798656816750; 
 Wed, 30 Dec 2026 10:53:36 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:36 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 5/5] binman: Add BINMAN_X509_KEYFILE to override the
 signing key
Date: Wed, 30 Dec 2026 15:52:49 -0300
Message-Id: <20261230185249.4128251-6-sergio.prado@e-labworks.com>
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

The key used to sign an x509 certificate entry comes from the image
description, either as a 'keyfile' property or as a 'keyfile' entry
argument. Neither is convenient for a build which must not carry the key,
such as one signing with an HSM.

Add a BINMAN_X509_KEYFILE make variable which, when set, passes
'-a keyfile=<value>' to binman and so overrides the image description for
every x509 certificate entry in the build::

    URI="pkcs11:token=mytoken;object=mykey;type=private"
    make BINMAN_X509_KEYFILE="$URI" OPENSSL_CONF=/path/to/openssl.cnf

The variable is a plain keyfile override, so it takes a path to a PEM key
file just as happily as a PKCS#11 URI; signing with an HSM is simply the
case which needs it most.

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 Makefile                |  1 +
 tools/binman/binman.rst | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/Makefile b/Makefile
index fa244e2ff36e..4a93ca063edc 100644
--- a/Makefile
+++ b/Makefile
@@ -1717,6 +1717,7 @@ cmd_binman = $(srctree)/tools/binman/binman $(if $(BINMAN_DEBUG),-D) \
 		-a vpl-dtb=$(CONFIG_VPL_OF_REAL) \
 		-a pre-load-key-path=${PRE_LOAD_KEY_PATH} \
 		-a of-spl-remove-props=$(CONFIG_OF_SPL_REMOVE_PROPS) \
+		$(if $(BINMAN_X509_KEYFILE),-a keyfile="$(BINMAN_X509_KEYFILE)") \
 		$(BINMAN_$(@F))
 
 OBJCOPYFLAGS_u-boot.ldr.hex := -I binary -O ihex
diff --git a/tools/binman/binman.rst b/tools/binman/binman.rst
index da7f3a2cb627..47018317ab49 100644
--- a/tools/binman/binman.rst
+++ b/tools/binman/binman.rst
@@ -2242,6 +2242,18 @@ BINMAN_VERBOSE
     Sets the logging verbosity of binman by adding a `-v` argument. See
     :ref:`BinmanLogging`.
 
+BINMAN_X509_KEYFILE
+    Sets the key used to sign x509 certificate entries by adding an
+    `-a keyfile=<value>` argument, overriding whatever the image description
+    says. The value is either the filename of a PEM key file on disk or a
+    PKCS#11 URI naming a key held in an HSM, so this is the way to keep the
+    signing key out of the source tree::
+
+        URI="pkcs11:token=mytoken;object=mykey;type=private"
+        make BINMAN_X509_KEYFILE="$URI" OPENSSL_CONF=/path/to/openssl.cnf
+
+    See :ref:`SigningX509Hsm` for the URI forms which are accepted and the
+    OpenSSL configuration they need.
 
 Error messages
 --------------
-- 
2.34.1

