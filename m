Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148E8606A332
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G+gIvZyA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okXlWgfo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE1ED810F8;
	Tue, 15 Dec 2026 13:20:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A1pBoZDZc9hT; Tue, 15 Dec 2026 13:20:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A05F8110C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340801;
	b=ULjxXLV1NXy72S0D1jApnReF1a3dRhRUdlzXYqxWAUa+GounkvWX+Dzu6dFFNHSPbrMA
	 KivseuoMnEz2yXh5QxXvcrHBaA8uiY8qLgjJdCsLCYPbz7YbGwly6V47+grsCtrdMGHKt
	 8wkV+O/+0QRZQwmq+aB8GXjRaz/xzrqLcJ5qL4qyynq1uZXtX0FICcxxxs/fSDHXfITcv
	 DL7O6dL/5JVYg5cOs/6g2U+E9PCPpTXwhEzgF1RHMIvsBpmturTDnDpMMO7zMr5hxOHpJ
	 UOAw1RNUN9hizg7fqlEjvllZYmV2TRUHUhJWmbMlWAK/afrOQx+IDmny0uR+lr7phdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340801;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
	b=sOsx/GMyJTwDX/ecUqqcP0mBAz4WpMKR6K9/C9Ij9WJz/zENPwht6MSSTUSQAhqO39XA
	 Yt1gJutRau1B2dB80GgIyGpitSB019brNLFV5VgLYgTo1VAJkikUofTS8QB5nJB641ZdZ
	 r63PB1EC7pGDXZoAmEShFeIFO7M9K6Y7IAVtMSNi+RbrXUqeJvgTQUGFWRmAZW3Jh6t8H
	 vhcq3skYDKvfweioLIB1RE3uxDppFpJRU3tLIt3sUWBV6HAJCFWadwV+BH1xWVAHpV/dD
	 04ZJmtRdfZ7+VGXo0LXAagQPq/vuzXojQfs402ZsuAu3d4aRFI2h/gRmgPxCbHt50CA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340801;
	bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=G+gIvZyAY8FbnApkOSr8wxwUxu0AC97tjfXW2jrKf6IfkGi895FIkofOqzuf3fyy/
	 /UmuPXya2AKGt08a4pOMCTmNuCzhO7wmrZXAv3O6jFP8i87vXOj1SXmDWY/s0pVN3k
	 p0J1O1RbTnxU2GqUoNq8NBvv/lory8MoTKPyDYLkgv/5ev7UOuBfxz3mPKiPvnvRCf
	 P4gMOh7jK5CazixJuMZ6tBCcqyt+m1NwDU+ShcMom91Go22JCqEj0zxN+OqBA3j3bs
	 Vb7nYEQwAtYhLOTZ9SDSMSMzgjnsqS7P7bfuwp35jIc8MUh34huYhn/TlZ/kIfcUYm
	 ijvXedQoJgx5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A05F8110C;
	Tue, 15 Dec 2026 13:20:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 06743372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ECF9C40AD6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gGG5HHHKQ-CA for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45C4140AD0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=okXlWgfo
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 45C4140AD0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B2D04347E;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E57571F0156B;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=okXlWgfo8bLYQ3mhOflitioe+EBORJpVQAiIEzF6tQITcNl4rV4jlmZIckySQgq4a
 NqL2Hnbx85ZB0ZuvitdsXQf55og2WOLkTJ22MeO+ma0lK/nFN4b9siBxCXKI8Gc2tR
 pU8uwLRJnVSxYJ7R5jqVgHO4JA3sPUmMdBKKsnphSE0i+A0oX3/+lulmmBcE3RHres
 +NGIg5FZANonD/w1y0kHv1Gr4LXmLBsz/qa/gg5fggYe6FiTNuwV4y0DYoyz86BNQh
 0PUuQZC6aa4oglItQvb+nUKLPDzWAnZQ+9JrQIXkgKD6GJg6cqCihYj7XnisE2CCGv
 89iv85QAjDKHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 771155419A;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:38 +0100
Subject: [PATCH v2 15/18] test: expo: Test setting the background colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-15-1e92e78a87d6@protonmail.com>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
In-Reply-To: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2470;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Qi/ud/PBgknfypCyHlhV1CIQpf8RFmq5ilJutq+y6sc=;
 b=DnwZS7LRPZ7RrKExEZLSjvq5WNqRj4wcTmNg10cn8/pspt1yoOInBL7hgjmFHMHesR70Rr52L
 HEZn8NlLALKB2wJS/uO8VaY/BGTAd9J5VLcQwQH36ignchcGpHO9bso
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add expo_bg_rgb() to check that expo_set_bg_rgb() records the colour and
that rendering leaves the video device's own background colour as it was.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index 48284742b08..faaae178970 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1278,3 +1278,57 @@ static int expo_highlight_rgb(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_highlight_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Test setting the background colour */
+static int expo_bg_rgb(struct unit_test_state *uts)
+{
+	struct video_priv *vid_priv;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	ulong start_mem;
+	u32 old_bg, def_bg;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+	old_bg = vid_priv->colour_bg;
+	start_mem = ut_check_free();
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* a text object is drawn on the background as well */
+	ut_assert(scene_txt_str(scn, "text", OBJ_TEXT, STR_TEXT, "my string",
+				NULL) > 0);
+	ut_assertok(scene_obj_set_pos(scn, OBJ_TEXT, 50, 50));
+
+	/* by default the display is cleared to black or white */
+	ut_assert(!exp->has_bg_rgb);
+	ut_assertok(expo_render(exp));
+	def_bg = get_pixel(vid_priv, 0, 0);
+	ut_asserteq(old_bg, def_bg);
+	ut_asserteq(old_bg, vid_priv->colour_bg);
+
+	/* with a colour set the whole display is cleared to it */
+	expo_set_bg_rgb(exp, 0x0d1117);
+	ut_assert(exp->has_bg_rgb);
+	ut_asserteq(0x0d1117, exp->bg_rgb);
+	ut_assertok(expo_render(exp));
+	ut_assert(def_bg != get_pixel(vid_priv, 0, 0));
+	ut_asserteq(video_rgb_to_colour(vid_priv, 0x0d1117),
+		    get_pixel(vid_priv, 0, 0));
+	ut_asserteq(get_pixel(vid_priv, 0, 0),
+		    get_pixel(vid_priv, vid_priv->xsize - 1,
+			      vid_priv->ysize - 1));
+
+	/* rendering leaves the video device's own colour as it was */
+	ut_asserteq(old_bg, vid_priv->colour_bg);
+
+	expo_destroy(exp);
+	ut_assertok(ut_check_delta(start_mem));
+
+	return 0;
+}
+BOOTSTD_TEST(expo_bg_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


