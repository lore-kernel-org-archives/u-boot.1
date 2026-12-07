Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2853A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xYirzQ+J;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=qQUeW2O9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F16454067D;
	Mon,  7 Dec 2026 13:15:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KG4IJFHwMKBi; Mon,  7 Dec 2026 13:15:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B646940761
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649326;
	b=fFt3vowbrlSkES2VljMXgLVKqzr7mouCj9xxfhsidOKE9q7HDN5oHIJfAR3OjRhlbjUn
	 J5r1d11VdwaWvRTGRz3cIf91qXYB4YdZnszzf8SD1WlHQ7q34zoFsIeNAJyldDbseDXUm
	 NqMAmAkY535AZZEPsPj9pn/05KqIEu8mIBGIyCmSo2hK3BHuu5gOTE0mgIzQ2r3qKmSg+
	 gKf3XLG9k/buRC9is5yLks0lPalMJ266a04CiohvaVytgLkpQjl6oLSnkzn4pQ4yxSZIn
	 ikDMsc3IkoCt0xcgH5J/e2Zhzebh1E4gQnI10aLgWakjWhdFES6yo4BBMHwS6A9in5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RiTHOfbfyVd3dslxDRzncjGo2AX+PbQ3MOI0rAKAhVw=;
	b=rkSiGGUZu6FxTn5judu8Wc5593kyuDHo9Kna1EPqsyGHpG2r1Ix+k+XLotLdr3UYcVxE
	 VlhzGayBqd4fc2DpDdS7uifqJkXZBAJ//MO4Se6WmD65WG/LiYlE5t1LKSl7/1+SJdZMS
	 3UKwJnpubTujNQLEjwYkZXgmUkGJD0rr2hVpo2jm2gbmiEu8z+lAHD0svFmrtPoCIMGe1
	 P72I7vtu4SNruBCRHE25UW/e0cMoqk0rEk5QXtb0r3j9+cRT+lNYJbB5xLTjBDqQ8voUH
	 ucBZQTFABOdFotvdKbzvN5Ix3VJDIZS20Qy17ydPH4wIW0abYNzzY4fjyM/Tnr3iobg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649326;
	bh=RiTHOfbfyVd3dslxDRzncjGo2AX+PbQ3MOI0rAKAhVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xYirzQ+Juw8mRW2wat2jv9U1H3utXDhyWa7BSGHMbLZVGfAuLiJ6rSFyUoQF1LYD4
	 DHNeNsRYVgL3u7RHGkyUNy0SpOvDEyXpM6Q3vPZjbh5c+xrYqfvDQEiJn/r3P5Mfhg
	 0QvuK1hBI/JnMEnOkB3XxYTeqJ8LHNGGk8YbG0CKTEqBdUssVzc+DiQv6uq21QpTLJ
	 24Za4vkSzck+FEWZEoAhCzWrdSTbe0pay5LIj3+cOC1y5n2b8XQ+Far55mLAhaAjvI
	 W/qI8IS5a+zor2eK4XmDH6tc7Wo96cN+B/sPw5ynW97jnynuWupnVKJTbbXn2sAKCx
	 BsmcfTwEJqAIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B646940761;
	Mon,  7 Dec 2026 13:15:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 392D01C6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1F3D8606DA
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u4B6shJetTFE for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 07:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CDA1E606B3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=qQUeW2O9
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CDA1E606B3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:24 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 1775541149
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796628922;
 bh=RiTHOfbfyVd3dslxDRzncjGo2AX+PbQ3MOI0rAKAhVw=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=qQUeW2O9EsZA9JnGiQV/Kfx5CLftIRdIINXzob9ZVod6U81nASQ1ZHK8XLlS2F9u7
 Thts0v2GoAC1lxp8yLVNGgWC5M5hIt+x2s7YDSJp/ZFDDGDHvO8gKJ1qG2zita5WuP
 s43HuTh+uHllD9MaBPZv2EXu0n/QycaW+G1fmqdOsU8uQYzoWOT6lKVDmEPka8L57F
 0pB4G/LeI37wegd5bJEieW3GRuGs3wjKsbZkqeZ3ntk7GuApw0Q8+fbOhrRyQ9cIco
 oJoPYaAUgc8DuOaaQHMtn4hs410Wn0AudkM7zdj57mhkcODCyRATvFQwkGJlr1+Raf
 tUpY95yDUrexs29lS1Z9j7bTWsMsxGsndy/VtrJmEsdl7IbU2m05pFszKL+aOkCvz6
 H2lA5Q4FDoLRMzaO4yLzrAS000w/bF9F5jQphkTsP86TF01hM6AtjfP7uc2FEh/UkU
 VkyqKPMesuJvujjd0MflbVBh6VtJFBQcu0eCNsiS1Hq57bDQrfNMKSlcje5d0a0MBh
 f/td3Od1fz1EULc9kcHGw9s/Lg21VHdaOBqhdfi/I37bVV7bG3eQTI+/JKURY6ymd0
 Y4gMe6fJGpkkNq4uEqzyZAsJYF5SXJf78dv29lvCxODzP4eah76HGKvNK09AI9zzkP
 gETymHCWNBoRZSk9PmKY8NbY=
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f040056fd0so29117555ad.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 23:35:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628920; x=1797233720;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RiTHOfbfyVd3dslxDRzncjGo2AX+PbQ3MOI0rAKAhVw=;
 b=Nr8GYZMvILdfNXFp8C57KCDNLcqcw1WL9DUyT04OLoSquCPBV4m/9vPskNEvUOHHW1
 foo3xk5Kes7PCZ6k9/7T186a4LKVVTjERRY91W97nifDp82B+c817srueZj08qjBT1n3
 /l5LR9j7L6SlrjVSjEfJjrkp4qm3um/2mcEtSNfcfvkUQZmBB6fWiViFgDMN7sTMwMXi
 C7lNqk8r+2705MrHjYDdpZ7ObTOjkEorh5wgDq0+A7LjxabkkKxnBqwSXV5d9MMJD2fh
 WMrDy69bliZ6ImsAGZ7DtfJrgrJLJPPj6Rr71FDPBq7AvlrKSFrjPrzPlS74ZZZswpc3
 iBEg==
X-Gm-Message-State: AB4q+uH99fxXfQdW7gVmEFlhHmDJMCd/Tlpnn6viHpmrOw4gUkpTAJ21
 goffin4hGwM5jbNXlee1mHuOppqG8fMg8ogaBYplti1bm8x6If1eJNx/e+AqjMyw7oY8nrbpi3h
 7XSYED8s1CB3tHSpvdnr8g1aFsdPbytssJ5I3oj/DhaguYEKb5fIqe6PXj2mFPsJ7w17HNMXSbu
 tOi3RaE1OoBW0+KhYL0A==
X-Gm-Gg: AZFdTZdRouu0l5n5lddNMdMCoyBqLNMG5uu5j9/VzJfVNZ6G3tsWB3DROgZTfxakMjL
 jVz0fvGzWFf2WIycZJ/U6NdustHbH/HQAB25MPNMo21pDWVKm5yh9KUZ5bzLzGFWFXtsnSwoQfM
 cL9f3dxr0eHbWyR5l8yXAw9VJIqnt3xtD335FFTgKilj2eD8CNrOw1cGro5TtZ7tvT59ES7dnV/
 j4FUEFVvexZaHkitSvttZxzcYIiJmIgkLmNFukjLjBj716klaEF5KxsHbm2en/9I3NjEr7Qoefu
 QyH6PlO8gWmctlDvCSURBjsaQt3TtFCEvj7oj6KKHP07SF6MctIjihSwf2kUHwmkKFPzwtox9i0
 AjwBfuQTarMJh7G/zmI5TCrQ+QnBfOkQb3Glecx8RggAu+sbGBj3Q+AtoKAbQswfrEDyfUbvzBN
 69oRdUUprBJndkB/NDDNm4SmohXGazvb6a8hnsE2wQVzrrm5YPbwAyFzY4KrqRd7KJtrLxNzmCd
 Ls93x/x
X-Received: by 2002:a17:90b:17c3:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b5e061968dmr6003361a91.8.1796628920221; 
 Sun, 06 Dec 2026 23:35:20 -0800 (PST)
X-Received: by 2002:a17:90b:17c3:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b5e061968dmr6003350a91.8.1796628919777; 
 Sun, 06 Dec 2026 23:35:19 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d923-ff43-a2f6-7089-d868.dynamic-ip6.hinet.net.
 [2001:b011:3808:d923:ff43:a2f6:7089:d868])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d486efsm21210359a91.9.2026.12.06.23.35.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:35:19 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Julien Stephan <jstephan@baylibre.com>
Subject: [PATCH v1 1/2] video: bmp: check the position against the display
Date: Mon,  7 Dec 2026 07:32:15 +0000
Message-ID: <20261207073239.178366-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207073239.178366-1-aristo.chen@canonical.com>
References: <20261207073239.178366-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

video_bmp_display() clips a bitmap that crosses the right or bottom
edge of the display with

	if ((x + width) > pwidth)
		width = pwidth - x;
	if ((y + height) > priv->ysize)
		height = priv->ysize - y;

x and y are int while width and height are unsigned long, so this only
works while x and y are neither negative nor beyond those edges. With
x beyond the right edge or y beyond the bottom edge, the width or
height ends up as a huge unsigned value. A negative x or y, which is
used as is unless the caller asks for alignment, is converted to a
huge unsigned value in these sums. The clip is then either skipped,
when the sum wraps to a value that fits the display, or leaves a width
or height larger than the display. In each case the row loops can
write outside the frame buffer. Where unsigned long has 32 bits, the
sum can also wrap for a bitmap whose header holds a huge width or
height.

The position can come from the arguments of "bmp display" and, with
CONFIG_SPLASH_SCREEN_ALIGN, from the splashpos environment variable.
Neither is checked against the size of the display. For example, on
sandbox started with -T, which has a 1366x768 display:

	=> host load hostfs - 1000000 tools/logos/denx.bmp
	=> bmp display 1000000 5000 0

Without this change, a build with CONFIG_ASAN reports a faulting write
in write_pix8() for the second command.

Check the position first. Return -EINVAL for a negative coordinate,
since clipping at the left and top edges is not implemented. Otherwise
draw nothing and return 0 for a position at or beyond the right or
bottom edge. For a bitmap of ordinary size, a position exactly on that
edge already ends up with a width or height of zero and draws nothing,
and an error would not be a good fit: expo does not check the position
of an image against the display and the graphical boot menu puts the
U-Boot logo (CONFIG_VIDEO_LOGO) at x = 1165, so on a display that is
not wider than that the whole menu would fail to render. Then compare
width and height with the room that is left, which cannot wrap.

Fixes: b01c7923e392 ("dm: video: Implement the bmp command for driver model")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 drivers/video/video_bmp.c | 12 ++++++++++--
 include/video.h           |  5 +++++
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/video/video_bmp.c b/drivers/video/video_bmp.c
index c6710f898da..00fe37d196d 100644
--- a/drivers/video/video_bmp.c
+++ b/drivers/video/video_bmp.c
@@ -328,9 +328,17 @@ int video_bmp_display(struct udevice *dev, ulong bmp_image, int x, int y,
 		video_splash_align_axis(&y, priv->ysize, height);
 	}
 
-	if ((x + width) > pwidth)
+	/* Clipping at the left and top edges is not supported */
+	if (x < 0 || y < 0)
+		return -EINVAL;
+
+	/* Nothing to draw beyond the right or bottom edge */
+	if (x >= pwidth || y >= priv->ysize)
+		return 0;
+
+	if (width > pwidth - x)
 		width = pwidth - x;
-	if ((y + height) > priv->ysize)
+	if (height > priv->ysize - y)
 		height = priv->ysize - y;
 
 	bmap = (uchar *)bmp + get_unaligned_le32(&bmp->header.data_offset);
diff --git a/include/video.h b/include/video.h
index 8e4c1544e56..cec3d48d0f0 100644
--- a/include/video.h
+++ b/include/video.h
@@ -328,6 +328,11 @@ void video_bmp_get_info(void *bmp_image, ulong *widthp, ulong *heightp,
  *		- if a coordinate is -ve then it will be offset to the
  *		  left/top of the centre by that many pixels
  *		- if a coordinate is positive it will be used unchanged.
+ *
+ * The bitmap is clipped at the right and bottom edges of the display, so
+ * nothing is drawn if its position is at or beyond one of them. A coordinate
+ * which is still negative after any alignment is rejected with -EINVAL.
+ *
  * Return: 0 if OK, -ve on error
  */
 int video_bmp_display(struct udevice *dev, ulong bmp_image, int x, int y,
-- 
2.43.0

