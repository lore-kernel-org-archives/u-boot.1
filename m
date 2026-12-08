Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38841606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MW024ai1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DvkCyoCh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B1BEC60A9A;
	Tue,  8 Dec 2026 15:53:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eU6IidakovOD; Tue,  8 Dec 2026 15:53:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BF5B60AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745219;
	b=EYAZMqQ7X9lcxDtQd6rY4501CoD07dCB5t2aQu+PBuhmeIw7rDltKVyb+r8+2Z7y1LV2
	 EFWbbgBP7ApqdVT+84GbQ9/YRCFwLA/90iY0oI+hGtX0GDndNTc0lp4VQmhXAe2/bgFou
	 N/GLG06iPxnTIW+buhE0mBuAXm3Z3wzAff4eg/I+a9PX7T38b9Lt/grdZflj+I61Qloh5
	 pU/CdYJ2pyPW71yKd8pAH4/On2BRP/hnlNcp0YK4w19dWeCXCLr59Y6SShYubN+ITGyQI
	 RkrLa4u+XjQA/n1a208oAwCaOoHmAOvmsr+gI58zF//xlxU73qxOkKMaSbsyeUCnbaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
	b=YTK1mO7+Vbe2wCQwackLKc47ib6yV5nfCZ4ZC7ybTBNQKpr8g3Z8WAfim6ee3ILtjzDM
	 E3yuUgaC1j7tZ3tnibL3llmM8rV1Ze6XAVfdF12rWInWC30HbVnfPbsYor+rL6vA++AEZ
	 IzJhjcU565DJcEUhT2QwufS5d2F7c4ZWykmuOscqW+tp31WmhuRfkyMyBzg+ZqWHHHKQu
	 7gZbkmlYeL2/J9tCR0NXyJreRvzmXaxsC+KUzkoMTFqobUutbDIr1+U26yBtg6YLYGdN7
	 mptru7VTzaZ95goWdryv6iX859uYkR/aj7nH+K9UpzWFcH/7c/wh+cdAqZT7kMF2P7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745218;
	bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MW024ai1NPaYbidQzKvnXxD2cO7FJg5lXWrhiGaYf0z6zhI/W/1YAVfgvLDFnRRpc
	 Kh1oMANwUVJQ/WtUXK0ZrQVeLBKYSi0eCzrAIYcybWLFJYFxuE88ntcC9sBhaL7Qq/
	 qE6w1uFQkddDrQRLrIfn408/Lsh8SXVMuG2xJQjM5N4nc4Ysw1jE6DqoLPpCChHiQO
	 1ZTgBZGi3UT3BQkXC0SdxiFdUwGK5qBKjtlNsuog2X/H6RmhKnnGUEsiG3De2ex12p
	 7WjHULUg1mcsW00gMJI1cKAD7U0jaUMgUk2nHiITTsHu/NoqFCkw5vGPoa13Ch+VYS
	 VRupLnpxFzYkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BF5B60AB0;
	Tue,  8 Dec 2026 15:53:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 04246317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD716405CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v6xb_A1c_nSU for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EFC02405C2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=DvkCyoCh
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EFC02405C2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:32 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso44993345e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745211; x=1797350011;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
 b=DvkCyoCh8wW90xu0c9gIUvmvWOxfm2SBgkeHGzvf6caZA3lIiMnCsk8PoyttkdEVL9
 weJHeOPGQDRVBo4w2RnnN2VOgdFZU/U2IrdMkfVL0P2camNbE+TqEEoeQKXzPDa+JKgV
 CJpjJ9EuivyZwm0O54/arOAn+KlEnlJoyydPDkyxa2ZYIAfegvJs4cP5cHmkCesRjBbS
 kI/GCVnw0PRGmkFPDIda6Q3O2kH1aKiqYxnEMcSlXkEWpjiDTOs3VjC/3EneND//JBkr
 jsBQfHPvn10zn70qMZxB/8wrAxWMf3Kiv1hv1LD0N7YoEv+KlKkrI/yDCPqQxuXpSNRY
 BeIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745211; x=1797350011;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
 b=kdkcfXkZGD2fPVnzOxDuqDHNd/tpj+Ka/ZboxJvxVZAMORbVNapiOP7VhwYCH4Rzhg
 SJmcFfDa5NTNzdXDP6cMFQsbG2RhyocwSRckNn5OYC2M6tUAgKBAijqoCzxsjV4/eoT0
 Vdlvqu41tudzCV3FEzzFttQj7LsmGPtaMrSEoBO6cnp1Bd3VCKIch3UTwmA+cMB37zSq
 Ow13wOUMu9Cp6fDuCnEEoZ5yWRVmJ1bHCKylFX76FAs4lcVzVek7Bo6Yx7FVlKDctVs3
 ReZxSyIYTCCNY3veNOM7y9AoaxiIZJK5UjXCsYFiU8hg2eTyBcv46dVGS1dOHZBKlqSZ
 RvWQ==
X-Gm-Message-State: APuU4Z87HJts0+cLCEXHbrwaFD2fx+O+m4x88IcKnCeFkENik+CccaUq
 fBmW+Y7yi8GrtqRV8m8iiF1MDzjQz+sK9QjQmCTpLl1JPP/TAdSBviSHE2L9xmai/XgmdC2kmSw
 QWbfSeO8=
X-Gm-Gg: AZFdTZftKBDY8dDYwvCqAXn7GpcDR74l+bYedm3CmjFkYr680+joj/tWzGIfOvp4oUV
 w209B5xEFbOGcA7HyQkGZJVA4kdcM+4WQkXga/6SEZeqxSXE2HNNYaY28U5C91IDnVqL0nHTZCE
 WrYgUkrPhVeFZPJhy9ZlVrXjB1ymU+zBZb34CI5pCU1AKwU4nwogjQ68J+07I6EWT7QC0FnUMx1
 ncXthg4u9UaftREV+2MS34Z/4Da9xZi+cKmFWRESH35sessUjnUwqP9SugaZeotneeNHgujW5dR
 6/zHCxssKdKL05akVHfXjkU7jxiu295HY3stdOSYLHvG+BhLEyYXRXICoOZBrYHXs6+5WSeN/KT
 zBQFbiprVYJUUEvb2hETXJbpQRF1dgbSKpDB7BrfW/NCP65BWcwqu06CY9S63m/C/13KpkV1flV
 JkStlYhWR0GrisJN7bgsMgqJ19Lr7+EzCkj8pdz2JUCDSafZxMBKN3wW8jsdgxS0kNW10sks82X
 Qrne8jO83Kegv1x2HJGqz9by17HxQkxCZ/y2nwPUTt2hvbzja4asaQ9+C6TwLDp4pSIyvJrOfMS
 wsD+7id2lkqeEoeld8+7Z7UBVMOY6A2RpfwgKp9EqY04Bppa5DBQ9mNhh3QVFkp3+zMlklajBKG
 xAgTEfLsF0dgbKTyvjdQ7J1NDkl1GSb69nFa7M2kNFILUMyw/TNJzCLm5Mhz2vYZoP0z+EPl3Xu
 JyBSPvNXDJNQ==
X-Received: by 2002:a05:600c:4595:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bbeb851335mr269517555e9.7.1796745210706; 
 Tue, 08 Dec 2026 07:53:30 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:30 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:53:56 +0100
Subject: [PATCH 2/7] doc: build: install test/py requirements to build the
 documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-2-4e3a406b9748@baylibre.com>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
In-Reply-To: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The documentation pulls in the pytest test modules through autodoc,
which fails to import them when pytest is not installed:

  WARNING: autodoc: failed to import module 'test_9p'; the following
  exception was raised:
  No module named 'pytest' [autodoc.import_object]

As warnings are treated as errors, the build fails. The documentation
is still generated, but the develop/pytest/test_* pages are incomplete.

CI and Read the Docs already install test/py/requirements.txt alongside
doc/sphinx/requirements.txt, so do the same in the instructions.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index 65f767440bd..afc6bf830cc 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -5,8 +5,9 @@ Building documentation
 
 The U-Boot documentation is based on the Sphinx documentation generator.
 
-In addition to the Python packages listed in ``doc/sphinx/requirements.txt``,
-the following dependencies are needed to build the documentation:
+In addition to the Python packages listed in ``doc/sphinx/requirements.txt``
+and ``test/py/requirements.txt`` (needed by autodoc to import the pytest
+modules), the following dependencies are needed to build the documentation:
 
 * fontconfig
 
@@ -32,7 +33,8 @@ The *htmldocs* target is used to build the HTML documentation. It uses the
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make htmldocs
     # Deactivate the Python environment
@@ -55,7 +57,8 @@ The *infodocs* target builds both a texinfo and an info file:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make infodocs
     # Deactivate the Python environment
@@ -78,7 +81,8 @@ We can use texi2pdf instead:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make texinfodocs
     # Deactivate the Python environment
@@ -98,7 +102,8 @@ To build only the texinfo documentation the *texinfodocs* target is used:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make texinfodocs
     # Deactivate the Python environment

-- 
2.56.1

