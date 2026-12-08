Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDDC606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YrwvyWa1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LkFZz5iX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94DDC60AE4;
	Tue,  8 Dec 2026 15:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NEhOPBBuIQYU; Tue,  8 Dec 2026 15:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 44B6C60AEE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745226;
	b=bpmu8S3G0EV0Cu7m2XfuenPuSoGAGaZIFAbViPibVinjxV+sbqSblFa08vLqbek6q7ZH
	 kE/b11yS+XlFrybchF7OlRj7atoSJN+pf9+opX/0JU0C+5CHiqL/yIm/nXeMj0NYb6ann
	 i5NMFT2P+V0YiXsDH3lOrUplXBYacDwdGR4HNaixbhTiVQ0owVfZoe1ja7PENrWViibqN
	 mTHuAa6m6KpFe55DRmuoZH9CzOTiZa2edCEswXA6ophQ2mlrELxh4BvsktTcnag2HgyDo
	 PR7S8ED/hLUxoMkau6qtSPolnzix44Dya3xgl67E5h7e38ewieF0JRKqYExkVipyrCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+r7iqruWDr+WuI+MphenNoFoMYylkqjjYvW5N5mqdf0=;
	b=GWs1TQV4Fc2wV4mWTE5o6/v+F38O65IDgKPHKq3hKWkRvqUyct3XwZ+BC/UhDKYPpoYW
	 zf/lNNSjvjflzm36iwZad/b3m9C4If9itkuRtrB9fv93UuF9dYpHc6QqCHERPbi8ZGemn
	 8EvYr1kXyB0T32p+xKDG8+NR3v7ITrhKhuO7fs1Pppvo56fLrA6lhBeqTWCQ9yYRAUAd+
	 +G1/4C30oXDyvsDq1X9qeZnsLd3ljrJrCTeCzM1bwt2EB5Wobona/0gu5hCeneAwD1AOV
	 oSMGzplSpTYOeToO/o2V4tKS0GF3Da1fjLW/74277tGOkBI4h8HIWkm6TnIVxmgZ/bw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745226;
	bh=+r7iqruWDr+WuI+MphenNoFoMYylkqjjYvW5N5mqdf0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YrwvyWa1iFI4x2bpsMsACe/zZtglDgdKUKuUO1ZvaSe6L9ABZ35eqHgzgLs84YCLX
	 zOUOSoB+qXg0U0d9nBTk1H+o59o/DI/wUo0cj3MWrT+mKa6swe/VstVZSbzVuEgnnG
	 fNpA7g1oQ3qnyqBf7gkiiKnVssfjJFuhsfq3srg5RX1k7HJxnJL0wf+K3dtheeG/y3
	 2qducMemXG2MyFTTLYSi5AYuiBS8PZciqox3WdB8B4ItJx5DsmKZLduaVK2pakZhg5
	 fkQzqXe7jwsYe1K3nE8GP5OTQs76p33gyPpt/7G+jkrLOCKgXk9VfqrDRPZQUZ3sty
	 zIbzx3nez5iNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44B6C60AEE;
	Tue,  8 Dec 2026 15:53:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F2DA2FF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6590E405C2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3YqQy2WjeX1o for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E58D405CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LkFZz5iX
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E58D405CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so608057f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745212; x=1797350012;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+r7iqruWDr+WuI+MphenNoFoMYylkqjjYvW5N5mqdf0=;
 b=LkFZz5iX3J+0Yv6FDwV+0dEerceqE1pAjZBYGhkH3OEMHK/GeRcK6/ZBSB9+JlFUdP
 87YY5h/+USskdmCtj5BlkLJrNEovP4ArkUDD8T09zw/TR7Ro59RO8D899+eIMwbSxRdV
 aNN1esDkbJNePn5A3JCx0fkNPoMnR/NFzcoDxO5Q4RnHiXajvhNyFeK64aMfVxnwW1FG
 3pVAl4sawsKJBJL0M1YOkUvDvdQjSq0fEtV+XvXyrvHQNBd8jMYutvEcnW2EtU7I65Sj
 8DJh1g+WYM1+eqGk07Y1Ad9GTBiBCCUFh8NAmyYBaEQa/Fx/9MoAyoXTMpLm5L+1H7U3
 /qww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745212; x=1797350012;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+r7iqruWDr+WuI+MphenNoFoMYylkqjjYvW5N5mqdf0=;
 b=T/DLvW6ZstNNGp9s0hhdfyvmbi/rzvqEeR3cKv88Op+HTD8fGFC5y0PkI+Z6RbV+La
 aLm6TpXu/4m+t0b7tfD4Vrsq0oBeKA7CBTpglb6vOTEHPELb1QB8vAqEYozlC+/Mydci
 T0smapbduw3bjuh2n1aEHWgOfG/tRI4cGD6Dn6T7rysut5qF3SoOvgrCg9r/oauK+Bw8
 3d5OjJSx429eZYRqxtz4I7XS0Lgk/FB+gCwbaQUQQh2f2SYD6G0C7DiedJkKg001BYLK
 wdTDhp+oWxEP4vQwC2GEl0S125DASkigohKqki1htoimEZUMdSkeU5k5xkgVJ+/9tRAM
 n5bw==
X-Gm-Message-State: APuU4Z90myLwWN64twVonwt+I6V3/e78nAwH+9mSFKnSAsVlnby9c9bj
 DGZgRhpQN/YNXpHw6Nq3jmJ9IUl+2BOynHpBTFuMhp/jw48r6ZrReuv57V6/zLSfwKO0C4QXXxQ
 scxo6++o=
X-Gm-Gg: AZFdTZeR6hf6f9Wwb00g3PHUglkVYkXk8jM7LMP6ynItoASwraPK1+SaHDcYoRh8tp7
 XbtGle8XfVWRXVn0sqc4sLic8waH3M27HO2cku3Fxud9ghm2Lt0ddsHh4hYsSm/OPQYczt7K148
 +3DhaQuQ0Q/1t25rVlo89A+x0QlGYY+Vd32ni9XHP7eVas/9aAcDxXK8pPXKeuwGVl+25kVfnVd
 +Xru2xJ/SAbVukeicxy3V9dyFajyyiB+viKIsRkeY6CkmUq6t3tKdlsvVhd5Rh79hQlBULXqchi
 vKtsJcB2A0BK2aW74jfV1KoDRzIuMxUJdkLBB5HOv0QOc2qzqP71KnxJBPEUBy9VMlW3AlYm5Kl
 348H6kBL/VZD2tLgYPUhOT5iRRPB/H/FKYLKGCGGBpWjPuEOcwK7vRXMgBrWK4BisIMWkCB3rp9
 m/JeJA8BcwxYe0yBd9G5JycOy4nQAXGLCquV97cF4Kodi4VUQOPMLJV/ZK4otGlM1dPfZBnOTdC
 p+gUYLd5c/WS5WX373rINi2Gj2c/aVA7M9Nl7xud64NAVICJj9i8q1pq7l42xRATdIUEvZvVwUt
 YtLx5opz7yDT7Ocxy5LZfdWiY8Aln2Wl0NTBUFYlD+ngqhIFwrgLHtI+B71XJbUSPIb5TrFRoCt
 NnfeeY068csceCxoHTJdXn+8wIux/pdNslC+WA7ysV4Tg3uhRje79ccIW2GxZlPA7g8R/vT8aHw
 lbxgmvp/2RSw==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:6f45:2a79 with SMTP id
 5b1f17b1804b1-4bbeb8bd828mr270600595e9.22.1796745212092; 
 Tue, 08 Dec 2026 07:53:32 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:31 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:53:59 +0100
Subject: [PATCH 5/7] doc: convert SVG images for LaTeX and texinfo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-5-4e3a406b9748@baylibre.com>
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

LaTeX cannot include SVG files, and kfigure only converts the images
of its own kernel-figure and kernel-image directives. Many pages use
plain image directives with SVG files, so pdfdocs fails with:

  ! LaTeX Error: Cannot determine size of graphic in
  boot_diagram_am62.svg (no BoundingBox).

The texinfo output has the same problem, making texi2pdf fail on the
logo:

  u-boot.texi:10089: Could not find image file
  u-boot-figures/u-boot_logo_with_text for pdf.

Enable the sphinx.ext.imgconverter extension, which converts such
images using ImageMagick (already listed as a documentation
dependency) for builders not supporting SVG. The HTML output is not
affected.

Also list librsvg in the documentation dependencies, as ImageMagick
needs it to convert SVG images.

Linux avoids the issue by requiring the kernel-figure/kernel-image
directives for SVG images.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 2 ++
 doc/conf.py                 | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index afc6bf830cc..04c1685e199 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -15,6 +15,8 @@ modules), the following dependencies are needed to build the documentation:
 
 * imagemagick
 
+* librsvg (used by ImageMagick to convert SVG images)
+
 * texinfo (if building the `Infodoc documentation`_)
 
 When submitting patches for documentation always build with KDOC_WERROR=1 to
diff --git a/doc/conf.py b/doc/conf.py
index c2f8140d722..400e4c74713 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -133,6 +133,9 @@ autosectionlabel_maxdepth = 2
 
 extensions.append("sphinx.ext.imgmath")
 
+# Convert images LaTeX cannot include (e.g. SVG) for the PDF output
+extensions.append("sphinx.ext.imgconverter")
+
 # Add any paths that contain templates here, relative to this directory.
 templates_path = ['_templates']
 

-- 
2.56.1

