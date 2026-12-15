Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34E1606A683
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rK9wQdpC;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gFHnS24V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B538560786;
	Tue, 15 Dec 2026 09:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5j1cvVysR7sy; Tue, 15 Dec 2026 09:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C799D60649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328710;
	b=TKACFPoWgx6FLtheWLanomn2ADVL06MaQaxv/2s4kOqYWt1ifQGvo80B4Z6gYC2VcaEr
	 dRikXbppk8QINAm0NNIcDBNL0VvfWejijNUZNPs6bt9tVsxMYUgo1jou/DAe7kDUjjGAo
	 goMbLqXQOwyu90F1DS0KWMSz/ohxzyhk8eqybiXIc4xRM+qTBbNuElJ9URsW77FH75W52
	 EehU4V069AvQRtCgfBvlgYMhLQufoYo43P4rsIaEX39NX9NISnm5eSkCRlej+ZzY2uSyx
	 g89p+zA65RCUIYl1SgUFwKTdo/OaXJ3fi2dliLTAjuOomF9uUGVgJ5I4eoDCj+edFJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=uK2qk3cYnMKpqVJshpND5c6g5xGAX4G+j0NSAcBwk20=;
	b=AujNTrOlMN7GV+RDGmOyFjc3SP1X2Gjq/YrOolm3Z5XK6IMC2h8ZPXussN7ChX1A9It+
	 LhmMd12YTG42CZXqQAQIvl2za8rSmhYezGErjaJAnfTVVMWbMBI/+cK/8sYFKk4KoZrBp
	 98NRjgx1gfY+Y8wHfv/+leDxbHSQ8vBMAGVhxwxk9sp4uFjkFNlA1cysLVJfqZsy5Vcus
	 RhK2meSlUh5Rf9n0//Nj97vOxB09wicr9BpRUhepRI8BfOrO1iqK8AmbLKHbJ6fNlZWSi
	 MaGeqhdbOr5nbrishABkYSGi0JT4QQsM84HQmNEnQ5NdsQG6pA2hdkYbvavqhydg/rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gFHnS24V;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328709;
	bh=uK2qk3cYnMKpqVJshpND5c6g5xGAX4G+j0NSAcBwk20=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rK9wQdpCsoCcDxjK73+LrYZp4oaLBfdzdkoEt8AxgeI8Td8+vXzSRDmkMRbP8ycQ2
	 Z6No2/e75IaZFBZ1CTM00y9A0u3YLsiwYPTrCUbzeARwMHAyJS/7Ttb/QSvYWzIUvy
	 aHjE6znUUKoflCGfriyX6+xkp5K0oA7JHYion7vYif4yk6SSJrUVTmeF6tcxrCKXRn
	 b0bIPKPwsBW8+996d9NyB9YM/dcXt4pLqVlGpU0VulMm9ECdDSgAY8jabE5TJTvRuw
	 DfONkFcpQVzIWurMw4UGQb0/AoH6FATkqzx9foSXDE9mAJRUUoFsPQNdPirGIDY9D6
	 mZn1qX+RbDGEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C799D60649;
	Tue, 15 Dec 2026 09:58:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E89E21BF
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD74960649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KCgeXhhrjLVY for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0917605E7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=gFHnS24V
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0917605E7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:58:25 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so5666875e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797328704; x=1797933504;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uK2qk3cYnMKpqVJshpND5c6g5xGAX4G+j0NSAcBwk20=;
 b=gFHnS24VELXaloDz4W45cccwKPPaRpH8JWkFT8aMW/X+76JAHPAaCQV/xPThKgMG5Q
 Fvn55Ix6/HijwrYlPOwvPQ6uqpsHnS1eINllY6Z4lhAoI0mUMqVtBMU5lUe0R1cycZVI
 OMvMjPgY1Epj5UqvwnRDtToNnLxsYI3QqRMMnqXF513AJkgEyVmrLV3c4k3sGeoMSBHV
 yHaXMOnIF1M025Ae8aZuRmUKUBa91tt+Xd0Ix1ziCCMTlekuL73B5mxjbn48coTL1CEp
 bUPp/OlVxlGo+T/LTetCeDHyDJ5JmcBMggNkpZvA2b8Liis50PB+uoj7c3wGYFNGttdW
 dCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328704; x=1797933504;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=uK2qk3cYnMKpqVJshpND5c6g5xGAX4G+j0NSAcBwk20=;
 b=0A5nJTRFk4qnaITXVMrHA0z8A22AtzTE5wGHT4CwU3KbYAIg0fq9zGDczfBeCJF6j7
 H8QlwbQyqFnVYQfYUvk4KK0aC1RLMa1yz4fAQJCtvhhGhn5n07HVN6Ym0nw/ufsppT4L
 tSXXKzlyDxe/M0UVhUWDvuwyjeNec6CfE6YiHqHPTm/DJOuN1KbFmZt0b2QhasVVOF1B
 VsmX/FJ2ejLD89dXh+y2Bv3UAgxNGxvRydfVTm8U4IqwFdajpjMLEkzCEg1IDn/Kxl3d
 3pzkv11qSukPs7WWJ4DWqYTmOJ2v5RZBaZb9PQDpjrOt/zasihxJAIwfSoO5DcyUVDZ4
 wFJQ==
X-Gm-Message-State: APuU4Z+i6StFYX4oo0/bf7rCJX5ffPzti4qc+4dW01lr4bTqC2aAQhMk
 Sd6h5FcgCSVinyNA/gAQRixSK+aoLhYuGFIOWrw4CJfLdv7t90Y/WrYxQxzmdT7Rd3U=
X-Gm-Gg: AZFdTZfURR2LOeeo40ijX/cjlpl22hQUftCIrdY+eLiG5Gg2ukhLVCGTnVBtelw7C7s
 UJ86Cr/HSjQVaacRgia3mTI4zZlGRHvAN/r/njSBzCaQ5YmBSPC7rmhRj6RbmetJdNx7Yndjyb0
 t1DsQxi7keqBr5WqCRrxy3mfzlUGUefgXx3UKr0vyKmpKqrTY5oZhlLkH6BaZtSTQ6Kx50jqYyU
 /aTcI9Ly+E4h2aKTN/Wnm5Lr4b7FE/F6D3DZTI9cySGmTHwBprJThK6iQZfvf6Of5wKluff9tTV
 /bNX+rHZacE+EXH03/Om1T6St3JfEk647UtTCjRcQ6IR6KtbRDJlarOnKfRZu7rprHQ9y+FQ4KP
 S0ImB1j9tdiWneMmVkeaYLlqqz0QXQgbCyS6cMmSeMHWEh44VETcn5D4hyc/nbvS845gmDd8VmA
 1QR5WmDSX4MaOhSid9llNkZL3m432Lusg7KZptyCpF8vTlLGqm2/GzIp7JYw7gGfg0iqoT2LVYr
 YZaanjRGo2kto+Swho4A/Z0miMXvbCjCsw/o9Ig1+PQJHRXi3Grgo0EOktYuJidwlP9GGG+OOIY
 z2JAndXojr5djw5YM2Bn0Nv5AakDj55MjSdiv9Q2XjbQjcRvaQL3rdpDL9dmlaZevEAHQU+zRb8
 YGC0XffJInaPTAki+B0BqVTritlsLmavOukl+2ol6tY9/Y8+qldUAU0VRTQe226FX0OiXbC2XLT
 iMfUPpotvyfw==
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id
 5b1f17b1804b1-4bc368b7d77mr168659725e9.26.1797328704075; 
 Tue, 15 Dec 2026 01:58:24 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfcaf37sm41915325e9.11.2026.12.15.01.58.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:58:23 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 15 Dec 2026 10:58:40 +0100
Subject: [PATCH v2] CI: Dockerfile: Add librsvg2-bin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNSw6CQBAFr2J6bRtmIHxceQ/DYj490oIMmUEiI
 dxdwAO4rKRevQUiBaYI19MCgSaO7PsN5PkEplH9g5DtxiATmQspMrTetBQcd4TKWuS+jUYNhDL
 NXVGVSVaJErb1EMjx5yjf6x/Ht36SGffcbjQcRx/m43oSu/f/ZRIoUCoy2uVpWhTlTau5Yx3oY
 vwL6nVdv6Zw8qDTAAAA
X-Change-ID: 20261214-dockerfile-add-inkscape-236f79804918
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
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

Upcoming documentation build fixes convert SVG images with
rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
the output formats not supporting SVG [1].

Install librsvg2-bin, which provides rsvg-convert.

Link: https://lore.kernel.org/all/16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de/ [1]
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Upcoming documentation build fixes convert SVG images with
rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
the output formats not supporting SVG [1] (Suggested by Quentin).

Install librsvg2-bin, which provides rsvg-convert.

This should be merged, and the CI image rebuilt, before the
documentation fixes.

Here is a link [2] to a job on MediaTek custodians tree with
librsvg2-bin installed, fixing the build.

[1] https://lore.kernel.org/all/16a47ab9-7334-42a1-b81e-9e8ad77908c9@cherry.de/
[2] https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/jobs/176297
---
Changes in v2:
- Install librsvg2-bin instead of inkscape as suggested by Quentin [1]
- Link to v1: https://patch.msgid.link/20261214-dockerfile-add-inkscape-v1-1-2aecbf633778@baylibre.com
---
 tools/docker/Dockerfile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index e666714f049..3b4ea1ee444 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -103,6 +103,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 	libgnutls30 \
 	libpixman-1-dev \
 	libpython3-dev \
+	librsvg2-bin \
 	libsdl1.2-dev \
 	libsdl2-dev \
 	libseccomp-dev \

---
base-commit: c25065766cc23b058cd746b3d62144bbe258a5be
change-id: 20261214-dockerfile-add-inkscape-236f79804918

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

