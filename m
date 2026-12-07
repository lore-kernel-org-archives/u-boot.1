Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E79606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O6CJDcqA;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tTuD9Qk8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6E4560741;
	Mon,  7 Dec 2026 13:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyL1_Tb7j9Z1; Mon,  7 Dec 2026 13:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1CAE8606F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649329;
	b=m+sNQom7mTwfE7/P+e89KemvQSgAcXo946b37J9letHsijaYiYEDD2EA7oZSm0oJassN
	 OzzN8jy6RZx3dzKSwmp43R8Pk9/nJNJsxI/XFa5c7GdD3ZLmCobjRS28rj0Qyl+Y7mvSK
	 1YbTxfICxhs+Jlj43Gll7kg5HlX752XaQnJUlwmgJpIwdEeZ0drZIb4MVbjEggaH4UQwg
	 7PE8ZqEuVX6OCBFBupqC/dI7wCniK4vFQ1LocthoGX42J84rE9lpeupzWcR7A41lcERjI
	 0B89LUzatdqg6b56e2s/qTKPNlN2trOGsu7gDEX7V4SFTVsGypmEsMZ+GBPuLmVbaYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6bRKwQ8JUwwqega/cp3fLvZsR6itvcbr/tFa9/mBdkQ=;
	b=JA2ZZf3/vfL6RaGAAAfTP1W/Vv9Zg6iwS8v2wnW0U0cUSOZVJIlpk0HC9kWFW47LuHI8
	 ndikoB2/L2AJXXvAHVC+xn+HachL9qZ7Luc2sHbfP1rQPaLW+7i4Q28ivw6v1Ysd8kUpL
	 dJiyLtitnrPuZHrjbKrYzYeMyzEGg1jtDLXIgu8M+N/scibywKocWV0pVzGCGkqySmh9w
	 O3d3lR9+X5HGwvIrLXnTPEFnssaTviyBnpTumORWvw9n9SeL2HHWIA1UGF5VJMw56HvGA
	 PVo7jw+AFndN+LK7UvrwM3XuxN+CtKBQ4KOtTTT8y/owa38UYt+cNiXH7C1FN2TiLbA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tTuD9Qk8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649329;
	bh=6bRKwQ8JUwwqega/cp3fLvZsR6itvcbr/tFa9/mBdkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O6CJDcqAXirbiY0gbLgmHu8pv7jr4URCu6Uklj9dDLluvK0YMRfpFs9t3BT5qumrr
	 1aciCJyVbFfl6qbsbuZljyUaPPqkttFNvOFPMpzcDe2Hmi/7osqV0t5zsyBFnNxI8k
	 Q/bYmEChmt8iqIvwweApoqOVhjs9p8vKxd5ElZdcFjMjxW6Mp6Cptitr4l1HQ74S47
	 Ee26tmgMQ7nlPxDdTYwEprC2MUE1Zbh7QBGwNEOIL1LovqeuI01YIKM2YghxS1EWrz
	 BY+TiPHBm1mVGIOm68/TccSBqNr3Uzv/3iBCEpBnKiYhyQtnfRQRRHJdE8H+X9PfcA
	 il/tb38UvYwXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CAE8606F2;
	Mon,  7 Dec 2026 13:15:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E6A5D36
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5C29D606D7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jcdy_tTOt0_a for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 07:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF5C3606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=tTuD9Qk8
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF5C3606D6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:25 +0000 (UTC)
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 304D041047
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796628924;
 bh=6bRKwQ8JUwwqega/cp3fLvZsR6itvcbr/tFa9/mBdkQ=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=tTuD9Qk8crDetPQOo2G3+05M9oOchmIC7/cvfpxctFkw7To3b/yYFWifMW5aZlICV
 zq0cmQZRIaTKs9XPjaQlMSm0T4vCImOp6dbIP+mSNHuu63TEQSpBVGBZp4dkpCjM3M
 q6yslbcuKtu0CAl5N8zEVeH9JJX8vvjha9wSkHT8W3ZxZL3Mg5Yt6Q0IaQ2DsrSgM1
 iZ5NlGYe7AqAIJvO5QPfj6Fz/eqBw81Es6FZUpjHkOA0YmF2MQprsIgL8nMkKwBc7w
 XUil5zbRASltjzXs5mHOgOuDQoPhZj5hRcPOU1YaV4g2RicR5TDhpkbkXNU6i9q/43
 pFDxn52dyhGzFMgGhtGodkGQxlKdVDbo+EAF1jtBVpvTxx+wg9n7CFDd9hDaZpRpL1
 5MRDlpEhJNI7X/bYZ2smCtjs5vT1jq7DJk31Q/J6Fou+zfOoXUwAV25B7WoZtEdQUj
 R29Tac8Y0OyGLED0JXHcU+6/nV3FDHVUrSOtGl6QquWYGXqrJPml80XKe4k9FdF7ew
 Q4LS42EnwmPrxpkOVyWUJwOrmD4nE0u86+xd9gUEreh5AU5PJDzSXIle/VT1LS2mBb
 YmAqss3KYfI4F6JZ87jPSQMZFseFm64AHSKH5PcVszG7Xr6gE5eEp1DLN6GoW7Gb4C
 1Rv+0+jXSo8UVc6zEyY5r3cY=
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2666598a91.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 23:35:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628923; x=1797233723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6bRKwQ8JUwwqega/cp3fLvZsR6itvcbr/tFa9/mBdkQ=;
 b=tZPgdFWSHe9FG5WPRxumWa2Qf09wKbl1CbvWFSTv5bTGxUwTBYcOjhmc1yo8WJ5Thn
 9Oh31cVd2rj3LO9OytCWPsAezNnZKlopU4OseA8VZQtJda5WuOBjcNf+hb9xC+GV/4qe
 iWOmPyZ0Ov7f9gC0TiM2T00CqzjyCBud/HpGpSV8IVNleS+a9x5Cpm9sYsAC6eY92lKA
 GP2Tckdk3hjFSNucudLooTKWNKnB0g1jsLhQxaR1xMnSSEB7hN/YSYxle3nBr9uNYBIY
 jph74uFI6gd8WmF5NIdx5Ugh3eGAWRj43By8F7L74y8qUx/wwKETHgSJi8abodnqSU48
 GmfA==
X-Gm-Message-State: AB4q+uEPJNmlGzyEnWP+W5hRQBpxUnS+PUZVBm3AfYW8qL5oXLihI7YF
 oa5M3VywK5TgdlRclf+O2TNUE+T7e8EpCRpIdhm+fr1XEuQr50qhfiLYOTKjy2NOpzY+AoQH802
 dkHnsc5LNYZlL+ApMT2KMWAReZ9RL8NZaWGFdKVKqyuLh7IwCg32vpL97zyOYaam4HBaP649MeK
 2bj0SXxJYx3hnTVb4aEQ==
X-Gm-Gg: AZFdTZccR8gDsFLmwy5pyJGiudcKM8aN7cMZioVpEw1RwvG3QF93gz2jmUc8hyXkMRk
 5lK8VB5FMDWP6eDeyEMdPdNWvPgGn/zoV8G1BZ3RhiP4Idsfu7HE2qev/KOEAJe6FhJJ+iv0JPX
 ya31CEjhSN5oGRNn+PN5DFKMUfp3XGRCJVodw6hTL4U9POURaKGBlK4YeREaxK6LlFkJUdBCAN5
 nSsEZx2SAyIARvrMUMzr4tWEmK5NWiAXeh0wKlp4f/FPgnAnTuv+9umv8JNwExCoZksV9yNps12
 N4LbAv8rTG9N0DF/t4oNTReixMZXO4ihg1DbyYDB6so7CMcprIXm5rJ4UrB33MlFNXgcfWFYOzl
 DA7fsawykGEcOiAHNocYF1RAWZnvt5jbiOrncZhbzUpp8OFdyQZaxmm72MJ7O4D4DsfMmUl1jib
 ATI/Z04LR1VF3ppFHo4EouiqIjIGbYCjWOCCz7nIu6J4N486FA1bFLG5MqV6B3tE5HrNmnD9tGy
 ePK68Z2
X-Received: by 2002:a17:90b:4cc9:b0:3ab:413:49b6 with SMTP id
 98e67ed59e1d1-3b5e06241bcmr8836782a91.41.1796628922655; 
 Sun, 06 Dec 2026 23:35:22 -0800 (PST)
X-Received: by 2002:a17:90b:4cc9:b0:3ab:413:49b6 with SMTP id
 98e67ed59e1d1-3b5e06241bcmr8836762a91.41.1796628922170; 
 Sun, 06 Dec 2026 23:35:22 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d923-ff43-a2f6-7089-d868.dynamic-ip6.hinet.net.
 [2001:b011:3808:d923:ff43:a2f6:7089:d868])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d486efsm21210359a91.9.2026.12.06.23.35.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:35:21 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Subject: [PATCH v1 2/2] test: video: check a bitmap positioned off the display
Date: Mon,  7 Dec 2026 07:32:16 +0000
Message-ID: <20261207073239.178366-3-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Display a bitmap at a position beyond the right edge of the display,
then at one beyond the bottom edge, and check that both calls return
0. Check that a negative x and a negative y, which are not supported
without alignment, are each rejected with -EINVAL. Then check that the
display is still blank, using the compressed size of the frame buffer
as the other tests in this file do.

Without the position check in video_bmp_display(), the first of these
calls ends in a faulting write in write_pix8(), as a sandbox build
with CONFIG_ASAN reports.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 test/dm/video.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/test/dm/video.c b/test/dm/video.c
index cc854d0e042..07d4e8913c7 100644
--- a/test/dm/video.c
+++ b/test/dm/video.c
@@ -471,6 +471,33 @@ static int dm_test_video_bmp_rle8_oob(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_video_bmp_rle8_oob, UTF_SCAN_PDATA | UTF_SCAN_FDT);
 
+/* A bitmap placed off the display must not be drawn */
+static int dm_test_video_bmp_offscreen(struct unit_test_state *uts)
+{
+	struct udevice *dev;
+	int xsize, ysize;
+	ulong addr;
+
+	ut_assertok(video_get_nologo(uts, &dev));
+	ut_assertok(read_file(uts, "tools/logos/denx.bmp", &addr));
+	xsize = video_get_xsize(dev);
+	ysize = video_get_ysize(dev);
+
+	/* Beyond the right or bottom edge there is nothing to draw */
+	ut_assertok(video_bmp_display(dev, addr, xsize + 1, 0, false));
+	ut_assertok(video_bmp_display(dev, addr, 0, ysize + 1, false));
+
+	/* Clipping at the left and top edges is not supported */
+	ut_asserteq(-EINVAL, video_bmp_display(dev, addr, -1, 0, false));
+	ut_asserteq(-EINVAL, video_bmp_display(dev, addr, 0, -1, false));
+
+	/* The display is still blank */
+	ut_asserteq(46, video_compress_fb(uts, dev, false));
+
+	return 0;
+}
+DM_TEST(dm_test_video_bmp_offscreen, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
 /* Test drawing a bitmap file on a 16bpp display */
 static int dm_test_video_bmp16(struct unit_test_state *uts)
 {
-- 
2.43.0

