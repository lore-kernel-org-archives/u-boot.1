Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D10A606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mx4r1708;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BIOgKpZS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8746760879;
	Mon, 14 Dec 2026 15:58:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eT4jYd2ZaGVB; Mon, 14 Dec 2026 15:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D304607DC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797263896;
	b=ZTxuOCEVyeeZpofpBPlSZWiZb0JT1TQ1EMmU0mA1vRANmyAok3ufOdb4SE542ShQJR67
	 43kUJHbZ7X1D3lJ6C0Cn0bz9Q0bB53LcsvsxLHgppKFRvUIXJ0pVkLhmPhyJnZw3vf8zk
	 fKsvDlvncLVJjOhH4pqFTo34/LP22DeaaBCYcmgH7RLNLJQyaPMhBzRNbmmbQMJ2SqG6Z
	 rMPudBe4udbEfdgNeeltQgGYfXMSvV5sxls3bbXKIihr0ZT8lRbWf2m+hUcBIjLRDLN4w
	 jw3rM8WV2hEc0Z2d2RNCYiBdrHfcTWK+sta9KMi45WuP4SPk59sE1W2MjciqTxHVamg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797263896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=a5yWW19NzNHssMwOLere4aut/lf0csw/KuMBp0p6UU8=;
	b=Bp6CoBH9B4OsGHBlQaGhx0x7sb70CSG6z2EJbpu6V3H6EeiTZbn0cVAFoI12oHy5gJZi
	 qIhD/XBUj1xXociZpghaHnoJltrKlHsnXN1MK7WaMZOBG0vbOenXpWoKJBWMxqKFE9acQ
	 rUalVFNPmIMinKbjiQAqSLTamb137SFGlT/hFGzC3y14woUUOZtvtRmGSNSDS/4LTPXd8
	 yAGv8wh2XecgO+A0A0bsbUnM9mO0Vl1vcmOhcM9vtEanAQa3boNtQlolO/1er7IiPKnuk
	 0cVPajrX+finoZjRekqwTbe1F5Zfw6b9tDQo6CZJuIDC9OOCjy9FNmPpyUhqbue8iBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797263896;
	bh=a5yWW19NzNHssMwOLere4aut/lf0csw/KuMBp0p6UU8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mx4r1708aeyNWCap8EqFgRif24OEb2pBN+R0bK4YCgRbKqofBMekbCVZ/JxmzjNA+
	 qaCT3B8X0bS5QqisdZDb5Kf4fAr9Pb2fuqjoMR0cuVQudCtjv0/DRppMIg3VtH4zQb
	 5p7WQFaB60Mi7CUwwOTi8ye/tnOO4aEb3Vyg6NHS9z1KSSrulIeo2UjJpQ3fIGGrqY
	 TCxOY9bKx9j1lNh0G/AsiMrfCesByagD+lUHRusujzGkwfJ1tlwhcjqqPELKH/8kFp
	 WHlbj+8maJtA4rvA3gR7x8h263UwVAIYttzwyDE67s79WPukXuXzWLDmGknNM89B2l
	 ye8Q/b2rWbbxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D304607DC;
	Mon, 14 Dec 2026 15:58:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EAB6CD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC2204057B
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qV_SgyTunlkm for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B48140553
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=BIOgKpZS
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B48140553
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:58:12 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso1785305e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797263891; x=1797868691;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=a5yWW19NzNHssMwOLere4aut/lf0csw/KuMBp0p6UU8=;
 b=BIOgKpZSY0rNuFz8e/4aFzG8mdjMwNI+6QdrqsNBY0T/RkUXhwoHsCu8fwR9oCVeOx
 3dK6p84pfyKjNg6l9DGQrwxX3ZfeU6P9PEYDpEXK7ql/iDleDh10U1xZ8sdmw/Hs2mui
 psULZXeuxKDMxFUh6zIeAYSh7TU0B5oitRNN7YSUmpMQucQVTVKdFrWEFBSLSiSwHgKl
 N8lEF1MOj6JnDBxuCVNoFhZYFB83rD5gR69D49ibDnvmSqlDitbJra1HDKJW0olCpaK0
 6wYxPyWd8q0+LJezTykrOFmTZHXW9dKOyIxQjdec+ISIvXcBAQQX7+l0poe9XtN81yFS
 /xlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797263891; x=1797868691;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=a5yWW19NzNHssMwOLere4aut/lf0csw/KuMBp0p6UU8=;
 b=FKWqDcVq/HroYzKaR7158p/eK0/R8Y0Q77fgr8HUzYlOgptA6xPXWYznqLH4N3rti4
 1NySORfpXb1WwjFNuY2xq67WehRee7oHQgr5sd3o8SsZbH6xSe41dxMZBBqyxJJ+3BF+
 OEkthE6nhOcO0rk6mHKrGeADS8I5bqqHYXFvs8XdYo6tG1tbOQOEcJp1stQmW5cop2DB
 z6/GsLyzueF+lo08ebNZ2u5cZyIozcNezL0lUANbh2NlDEl0oCMsqNmy/A2wwdcocPJo
 mW3CMdk4liujMHtKs26Jz1LOnIp0uG06bRRETZddtbTQXRLYYz62Dw1WEytIdQ2LLIrA
 Ntzg==
X-Gm-Message-State: APuU4Z+VLNhOLOG9BZgJ9oE6d4b6JsqooEYvQCutTIzjHKJmJ63EPkyL
 BlayAvV84BDWl4FM0qfDpUEsKQMpSZLzI2snuBog1dpF0biVB6PBEMF++4RKgXt8Yis=
X-Gm-Gg: AZFdTZddVgMEFOnlCwUMhhVA3vrbQEMBnxjfZOtRq2REz4ar/PXr9gkxRS9sUMYKAfK
 5OKJ9EC+qWvhZZtd6WRNu57FUGtLsQH1qqRRzrnrg2oHUDqVJQM56rpcFnkJnFBpwdg/eue8IMp
 fgVj1j/tKcktlp8TkrMJREweEjuRsEIDbukbR+9gYg9f1SNDrdo7FWNJ1FnM92dXojwb15R6lsh
 Yt91GqKLWLP9ONb9gyAa3D1CmobEdZhTz7hYu3lqLwKy0csBeAbNtl3EqB5U0s9JgTlcMS1ryhB
 epMH6QtgQjvJrwDGIZpOzlqs52sTpGApTz2CYtCYRE1fiCwGnl52YfEqxZbeMNhMj0ef2hgTh4S
 GsvyPw8Chi8PQHT+SJnlrmzfc9EVb1G/Kpk6DH+mBBeRNJ6ierjT5EHSBpZCqH/F004hxgGKbUW
 MfG4TT/JqYJwf3XuWvBiHyc6K1S3oGgfpzNtQlz3UfhH+lPY6u2AHaDDyIXSDh0cwQS9427+leP
 suPdhzU5wg9Y6Ftiy5pvw03Kpbxjg/jddz4DnFhcHrZYeR+1Vx4+P+53IoxslA/03hs0GKEbbK1
 eG44maKXxjyBsfbG1l0mOcEB7qG4AbJ4YHdMxfe+kiAhgRLVn8XKIioKmMQFP1vAhvNNca3c5xv
 1frJkIZul/IGhDPIBDFm4XYUXYLGjuCy8lnFMUTdawUOylTS7AbKSlBa/UCy5SF1G8Zf5AGB8Cz
 Az5BERLsomQg==
X-Received: by 2002:a05:600c:468c:b0:4bd:8802:bf39 with SMTP id
 5b1f17b1804b1-4bd895ac5e4mr9794155e9.0.1797263891148; 
 Mon, 14 Dec 2026 07:58:11 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm173884275e9.4.2026.12.14.07.58.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:58:10 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 16:58:41 +0100
Subject: [PATCH] CI: Dockerfile: Add inkscape
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dockerfile-add-inkscape-v1-1-2aecbf633778@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJrQTBqxgWpf2rI6aQjhoSw
 t2tuvwW722kyAKlc7VRxltU5lRgDhX5m0tXsIRisrVtjTUNh9lPyFEeYBcCS5rUuwVsj2089V3
 d9KajUi8ZUdbf+TL8ra/xDv/87mjfP10I+K17AAAA
X-Change-ID: 20261214-dockerfile-add-inkscape-236f79804918
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Greg Malysa <malysagreg@gmail.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Julien Stephan <jstephan@baylibre.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upcoming documentation build fixes convert SVG images with ImageMagick
for the output formats not supporting SVG [1]. Ubuntu's ImageMagick is
built without librsvg and falls back to its own internal SVG renderer,
which does not support many SVG features and fails on several of our
images:

  unrecognized color `context-stroke'
  non-conforming drawing primitive definition `stroke'

Install Inkscape: ImageMagick then delegates SVG decoding to it
(svg:decode delegate) and all the images are converted.

Link: https://lore.kernel.org/all/90DCC006-F76D-4A92-997B-2A8A585F3F27@gmx.de/ [1]
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
The upcoming documentation build fixes [1] convert SVG images with
ImageMagick, and Ubuntu noble's ImageMagick, built without librsvg,
fails on several of our images. Install Inkscape, which ImageMagick
then uses to decode SVG.

This should be merged, and the CI image rebuilt, before the
documentation fixes.

Here is a link [2] to a job on MediaTek custodians tree with inkscaoe
installed, fixing the build.

[1] https://lore.kernel.org/all/90DCC006-F76D-4A92-997B-2A8A585F3F27@gmx.de/
[2] https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/jobs/175531
---
 tools/docker/Dockerfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index e666714f049..b25ade7be71 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -94,6 +94,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	iasl \
 	imagemagick \
 	inetutils-telnet \
+	inkscape \
 	iputils-ping \
 	libconfuse-dev \
 	libengine-pkcs11-openssl \

---
base-commit: c25065766cc23b058cd746b3d62144bbe258a5be
change-id: 20261214-dockerfile-add-inkscape-236f79804918

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

