Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB55606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XRwCi5bW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GVjGnGQN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7767160A7C;
	Mon, 14 Dec 2026 16:04:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fPDQJphXIE5G; Mon, 14 Dec 2026 16:04:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C15F60A99
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264256;
	b=Idrh9RfjcelnTDW4XbydPZ1RKW/oNLpTk9Gw1QRu5kSLDzUjWFMXva5i1KgjI84kwYMy
	 VciE6n0dfNTfgVgF3I0a4d6CEruzT+iszJQyume1o/ut3ZrG+9lnJV1ZFeUrABbTVcPHv
	 rMlE+0wf6698esnNf2SpeuGkSxP3mjNUL+mI8HgM8bInVtSdNeY4xTOmBIOzb6E3ENdhs
	 cOd7EoM/PizoTGyz19JeqNHaeNiziJgQQS70Dc3Y8W3GyRbiLGAjuG+MN713Qu1FwoeCN
	 nxznsD7CuoUkRZXwWDzPIRPiMiLM+NIGEUyzgVk9b1MBT0O7bd9htqahyeV0FtlPqsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=sC/ok+eZvmsrtpwRgA0Z4Pts+oC08J4yB1A4LoB7xx4=;
	b=NFbb5ub9h6H6wPu4bDqP4E+AdqRmmAVVzS3jY/Wt4YAdp8v1vrNBB7tMt/5BsbXWYMK3
	 moELQHhJhJoXA78032GHHcVKJBhbvO3RHBV2toHN9CH/GVt6PPUDpdKW827slj8KA7NVu
	 FPHlB11bV6J27m3fPsZNlyvqpOuManJZgrrHjWBt7eCGFveStejpQj+C3uLlSM5Fk1kUF
	 EuRhPGw+hhPeyqoz+pOG+GrCTIDiE02I39gTC/WEGXfiOwlGivCip2hutoNFnBp1nKI5t
	 cbXA58x9g6xwjZw4V+FLWCTLFatmhq2yIo/QoGjOxumytItYjsRrUtKhC7imR+w4ePA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264256;
	bh=sC/ok+eZvmsrtpwRgA0Z4Pts+oC08J4yB1A4LoB7xx4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XRwCi5bWkUSmMP6Ry9htO7R/KoQ3lCX96osck8+HonoZZpPxROl56ARrTm5EmZlfH
	 woaO7tIXzP2M54MBWq0to7nYvik/ICokS1MdLyd2hndWOHUTR7xdPfLQMePvOc0mNG
	 PE6+MfAKl3/Sdfx6Ky4LdBtMo+60X+X/UsRjvQ5KAhRquTql6Ui+7Vj/yS+XculZlN
	 ESE9kBAwF9v89lYZB3AXYBXW0fWEYXYAHGPcYPnpd1pJDK8DcyDelM+65ZVZX2MhPY
	 zWE6LN8Rwh8zsnuN83u17Nnm4jGsAq6hYY0PU2r8jhXYotNw0YPyATlM7UGqxQYYPT
	 aU5mFddaqi0og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C15F60A99;
	Mon, 14 Dec 2026 16:04:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5C59D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8C73740589
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9T4O-4F4fmMf for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9FF8D4055E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=GVjGnGQN
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9FF8D4055E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:07 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so133599f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264246; x=1797869046;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sC/ok+eZvmsrtpwRgA0Z4Pts+oC08J4yB1A4LoB7xx4=;
 b=GVjGnGQN/SrGiGbn//SyKBt+H0gywj8dTeGnFM3xn36t7b7Ths3Fqdo+1tMbAqa1pi
 4CXh7Tu+qXOsPP5pvdkYkf03/h7Wm1mgtSWu/jh0Y5V2C2YosHkvdXlKxeYHkaOIM8HT
 VZ4DuL8FDHvHILGzcIcXdd0fWuEPwJWDWu1hWQzlqXnqmo2eMIXYuW8nNuhWRWkqxkoX
 88/K6tJZ5Ni0IrnUOGrVn9yGmnCJWtMiFe5k7bDn56/zoCsBhYTi6nzIcbKfoVbg7kCf
 hYvPlUVKt9V5Cj6h+tDm0Ylb7bbt+9Cqetqa1sh8Ci7Cd+Kj9i/v6Hp8L9b/irw1ZRB+
 ccAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264246; x=1797869046;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sC/ok+eZvmsrtpwRgA0Z4Pts+oC08J4yB1A4LoB7xx4=;
 b=LOHZvJcMQqVLV4nLEhHkUnKmNUJxco98YW/1UMcEKTCDW0qupI65bmMBq9CQz4h2KK
 vliBlIbU3nKGtd2dNujLxhFB55adN76I06tWQhoxtvf6XllK/zv8nymbrcjd2CHt78sW
 ydGU16bcl+jQTLvL/xgJQRw6OiW/ZHhyoDNg9nL4ki6khpXaby0OVnaG5tKhEyYlqirR
 UxATgMpLREklXrI54ipaes58W/UlTNWR3ROXuiP4Aw/z0zu1jmFe1B4M/jUG39GAlSBP
 aiugyj1u+9KvPsnJwfMxTGdvHpuo8CIHyf3g5EMzq/LD5YJiOVonZ+t7zVB4Kca+V63a
 isgQ==
X-Gm-Message-State: AB4q+uGFB9S87m1HhTkNRAidvJ+KB0CSQUPYpTd6Oc7U+696Uy/sEDsi
 nq2cTFEqFhFimwSZioJfwNNZm4gSgbDZwGqkWHPDE0+y57q6LMIyqak2SkdbzmGNw4w=
X-Gm-Gg: AZFdTZcXfu6XSaF7w52BDa25cu+D/4h4UBq9kyw3pO3u/JQE+s/qtHv6DL7R8N3qCFy
 7rBVtWrpo97BkBISqSTyWFHaexTkSvuASnEFnlPxcc9aLGWnPVQNWTIjRRoXUwSF8pU76t71ewD
 86C+M3azzAZPWsi5Oeh5VI+Kl4p4pYIhZ/G+CjtcH/x0J6SRQ6fr705mHL3Jy5/Ass6QtO9pyfD
 HfWsN/fsBXfZbgPJTXkVVAA5dvcNVyGNeqofMuwcbRQgE7PVgbjniozHjsJ4/5exsfmppiJ5e3c
 idAQ7WsuIhreRdF8T8cLzSZnnfcR8cMwvAnLjiMGSv28AdEDLpeUbQU/6weWmHNWNQjJLXMenx8
 hJ9eQo97SSgZm9n+hT4xYgJMvSSGaUhrtZMW79bhy64olS9zKb4rZG+Jbi9dMozDvyFpJgZ8bJh
 jKgegDqwdMbsNOmvTEJkOD6j/DY9/Riteg5mNX74dNecQ0dAsKO4m9coW5ebf0bw/ODO/q7yq7b
 iMDRSOQC0KNZTYLM0AsxjZwOQLtmjf8jU7aT65s4EsVparD6lY3tr7tdYV8votoHkbAKc/AGc/w
 D40KhCZku0XlVt7b9c5xe17CWHXRdtbEBKZzY+sy/Sz5xJli3v66LRJhF7PTTy5JFlsyh3CD7yZ
 bN0pmtjCEEN7XXVDvfQRRj1gJdwfjfHVGQzJoXqVMiAJv+UN7U1cmmhXKznZXcn89NzU8U8jFda
 Ixsoa4z8YPzw==
X-Received: by 2002:a05:6000:45c4:b0:4a7:a8f:5297 with SMTP id
 ffacd0b85a97d-4e8a86f8727mr816465f8f.19.1797264245558; 
 Mon, 14 Dec 2026 08:04:05 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:04 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:35 +0100
Subject: [PATCH v2 5/7] doc: convert SVG images for LaTeX and texinfo
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-5-6c7ed0f476f6@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Also list inkscape in the documentation dependencies, needed by
ImageMagick to convert SVG images unless it is built with librsvg.

Linux avoids the issue by requiring the kernel-figure/kernel-image
directives for SVG images.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 3 +++
 doc/conf.py                 | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index afc6bf830cc..26405e95f18 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -15,6 +15,9 @@ modules), the following dependencies are needed to build the documentation:
 
 * imagemagick
 
+* inkscape, unless ImageMagick is built with librsvg (used by ImageMagick to
+  convert SVG images)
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

