Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC5B606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ewGLd92A;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ICiHuxnk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCBEE60AA9;
	Mon, 14 Dec 2026 16:04:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ktLmQwDMHqfG; Mon, 14 Dec 2026 16:04:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD503608AB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264259;
	b=Imd4wNGXs0T90tJR20mjX7auK9dpZ4SuZw7xjJyw99/NGMxBorYwUuzUksHbzo/8iCjO
	 o2iXTNa+qSeStKd1V5AlQKXkaqDUmRNFJBZXIXmmpm19HwidwbAiIWHPNBWC6lnD8X9Fo
	 7FW51P4VmfHlUa17rWue9lxjrSCsbL69LYeESK17Bf35Omf9tNIMvP/1AzW65QYnp52pq
	 3ta0iFNwdtWJ+q65EG6aucoYNxRV6avSy0ZgK2cElUq854IQNUOH+a41+cYL+O5WOTgE4
	 hhiobEt2kq/KzhPDb4fhkZ1saDsuKY7eKCyASq3mzQEB5RJ7oDKo2rIpIaAdFZ2xRvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264259;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jVaxumswYI/CPRBrcz0ENQROFVS91ohoMV0zXDrfKfQ=;
	b=dfZ6v4g8P2NXez0j3weusnGux2c0HL7FmquAbHe9zTVA4Ped6wk4SUTe/YuOQhWY5d9y
	 hwQBOU0Xsfgk59ernHZfn4FNvp0Vh6PiIyOQ6kPqrmUKSlEg5GUzNnIx+on3205j1T+9j
	 eXRO4y+b0LBYUmUtMMBtBrSR8OtJv6fPvOl8VVDxjekpIordI+vjzM+vGYghTht5XEbi6
	 mjC8AQJMYZ6eF7e9I79Byxnk6+PNuNx3p6b6o5nuasPD8uEGdZBHUNqcrkmjBRhR9ahHv
	 34CvP6JvxCd2FDFWz4bJ/lrcK7Ji+IMxcaKXqW5AuFHTykq2oBmQu1TM0kcPrQjrQ3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264259;
	bh=jVaxumswYI/CPRBrcz0ENQROFVS91ohoMV0zXDrfKfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ewGLd92AlBFbw15d45Z9vgWwAq3/n/wCp8nRC3D0LUhjMVWnseZIQZV8+YbPO960W
	 SK8yVxMGxMoc7KtJqnNVplSMG+K5xhRjCAURvctGP+23hrAeyrGxzFcjc7zWOA/O66
	 G8Y5vaHw2GKLKkH+oLajPGeDI+MnR8OvcD0CKwL1/MlUerwDErGm21UBGiW1i+NeDj
	 OxIb7QHwRR7KPqOVaBAaAF0ZYdkhHwrH36j0S7JGYIcueZr08Nx74J27pr40U9+/t+
	 09t+V7pVpuVaBZ1/hOeXC29bAATygozOX57pIFgBsVhZYR26YmQZMz96qeW2V9gIO0
	 +kx0Oi9ayGh6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD503608AB;
	Mon, 14 Dec 2026 16:04:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 32FBA372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 24DB74055E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XyepMF5sfBch for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43BD240564
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ICiHuxnk
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 43BD240564
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so3013100f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264246; x=1797869046;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jVaxumswYI/CPRBrcz0ENQROFVS91ohoMV0zXDrfKfQ=;
 b=ICiHuxnk1BMUNXvYg7rRS8LX3eLFunMEfDXtqiV6KYoiMfH/mVWY2XIL/i2LOOm59d
 F1hFBt5Y+/O3LKqvFiJo9KGN0MgAbofCrbvBPvcwZPi3CctfugZsHKFz0XeOJyUyel2a
 7zLRZCetP3D5DKNVrItw/M+PxGS8XiSIbyE+XfyYDSgYD2HH7wTWrTy0YXk2Tjp19BEd
 DjDRgukQeyZZPWia0okqsf4Q6uvH7V4MQaqxM50+bhMPFZ1TOSuePwzMPMN4VjMOXb+u
 xBb5ggSGMy+Y05TpPQZvxCFojI7W8j5gun54yV6iMvX72BS80NjYopUOFvAAgBmn0a1Z
 vBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264246; x=1797869046;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jVaxumswYI/CPRBrcz0ENQROFVS91ohoMV0zXDrfKfQ=;
 b=EpYNMl6FNx1vhKidOlZKDT2cf5gG6yLuIXhIsZB0ktSDBq48QjixeNFiPd3a2rqCsr
 SwmlgRtJ0EtBllTQdkxtLBAHeAcvhHnfaYMm8yoXXXrcGK5ISg77SQoKAtg2yyZIl8JJ
 ZNSzP2J8laOAAwBCMMhNNYDVsqJndhaVlgdyaXWXo1SkxkPj5RMBHDKfm3k17OXllKDn
 KbkUKyjlcsW4mTy55jJvhGlVVNA7VnUKoRYn0q99opV18Y7P+M4Ee3k7XdIFHpmMECmJ
 cpM+dwgldBIgIImHD2h+18IlJZj3iKelKlbdKUUOjh4xMwEaOpqFeZ5hOMBjd7e4OB8V
 V8Xg==
X-Gm-Message-State: AB4q+uHwvBmGv4QbU5XBOYs7aKent8av2MWWoUscxbADz1J5Ue2lnNbh
 j/7Cdc17uMPncIZl9PNVzzO2GbcNJwbMOXvCkhEoNdyaV1L45w52cK0SRy87kUJJjGw=
X-Gm-Gg: AZFdTZf9AykHTbyJLnFpe98/kob03hFR5iSJ7UhrJ8PXq3+cHAVQE34Pip526aimd7t
 /YhVhaxliJFCzN44xAOMj+ACfLnolN1I++o3YQO/CvTS7rd2ZKmld5rajfC54T2s7RXFoNCcnbg
 dAnIAptHOWe9bq3NP4bAVesF59+RB7Qn/bLqO07q2e9VsivdemtoDlV3OOgU+omMlIMV+IPvS3P
 idL5GFezrknN3WZHgljd1nHMQRErQftSo32ZxOoJuOKA13tVduuiENvuYRM7g7RG2sSDPLUrJYu
 kpBeO1ZrrpXfM1rAWmvGykOo3dZmcG1E4Aoj9338l4/La67n1IvvnpCQgxG5GQmMEyB2OZnMCwm
 anVQVa/Lh2+tfV0H9FrdnqM8SMBj5JCm7Hu7PnbEnVzGt7HAMjY8LG3F8lxWXINt2cU8sa+/4+z
 rrQ2GdmZ1kOXdd/tG+l+pIQj83dwO48q+etXbm+QIxZiPZ19mH0w4Ulu2pYummobo89s1Glqruk
 Hk0ATJptaETDJXkxwFhnFM6ZGADpfHSDlhXHDRnKndgzfjndPyRzBAPHuS8ap8FhueuLOlz6YGK
 xKEXLUum79AyYDnzBnDOQwUxIIEEiVhs0BQOOEF6/wznNz5Tb/MK35LSeF3neSm8hwH4AxReJm7
 O8H9LKmDMOR8cWFYXY31U8sHnRAwldjVt3M1R7oDYfltgwS08cTgzY6NhK4ZOn6F+o8B0wOoCFU
 pRx5u8NT4poA==
X-Received: by 2002:a5d:5d01:0:b0:4ce:f18a:4888 with SMTP id
 ffacd0b85a97d-4e55a7d97bdmr12990593f8f.40.1797264246229; 
 Mon, 14 Dec 2026 08:04:06 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:05 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:36 +0100
Subject: [PATCH v2 6/7] doc: build: use pdfdocs to build the PDF documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-6-6c7ed0f476f6@baylibre.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
In-Reply-To: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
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

pdfdocs no longer fails with 'LaTeX Error: Too deeply nested', so
document it instead of the texi2pdf workaround, and list its
dependencies.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index 26405e95f18..2747138fe9f 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -72,10 +72,12 @@ The *infodocs* target builds both a texinfo and an info file:
 PDF documentation
 -----------------
 
-The *pdfdocs* target is meant to be used to build PDF documenation.
-As v2023.01 it fails with 'LaTeX Error: Too deeply nested'.
+The *pdfdocs* target builds the PDF documentation with XeLaTeX. In addition
+to the dependencies above, it needs:
 
-We can use texi2pdf instead:
+* XeLaTeX and the LaTeX packages used by Sphinx
+
+* the DejaVu fonts
 
 .. code-block:: bash
 
@@ -87,11 +89,11 @@ We can use texi2pdf instead:
     python3 -m pip install -r doc/sphinx/requirements.txt \
         -r test/py/requirements.txt
     # Build the documentation
-    make texinfodocs
+    make pdfdocs
     # Deactivate the Python environment
     deactivate
-    # Convert to PDF
-    texi2pdf doc/output/texinfo/u-boot.texi
+
+The PDF files are in directory *doc/output/latex*.
 
 Texinfo documentation
 ---------------------

-- 
2.56.1

