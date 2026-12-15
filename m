Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C860606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NgPAbwvp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtm8t3TP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2CC608109F;
	Tue, 15 Dec 2026 13:19:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JOHg5D9jrIIx; Tue, 15 Dec 2026 13:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B5FD0810A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340791;
	b=RISYH5albXdVq2Z6Fxbk7eZzwjbm3Pway3dIr73gmbrBu7xX2CVzfPzcTDC5fITVkgmD
	 BLtee2QOgEgMzIxviYYZF1uSySIJ4twUeRNbi5Um0oCioFdGVMDmv9nvbzF+l0MNFFab1
	 FDQLa1E/m2d5pshLT2F7NEk+tNODnotM5tlG2wzCfBvclF0ZChPm+f6jPq/Vj4r8AvikM
	 cKzpiYcJzFaBGk9iaFUXXgJGA7+Fi+7gUohuzlmHLsPck64PP6/fVzOFwfyYfkxeGRLht
	 QjXD0fWMmcAA3MOVe3dUem6rtacve/q2KXBh2U9XSoNrBhSqw451Vb+rENh52qM7WPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340791;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
	b=V/P1o3jBw7Uv3AmKkR+rLne3F+I4ecs33tEM+dF9EC4/b6a7ubhPl1FkLnQtN9kuR4cE
	 TVvgnGGR/14DM9/o9uZO1rnsryxZngPwrMiuEGY4OzNPQBXaZM18nHbEEXZiz4ro2kxcr
	 gAM2emjfHFoLeKQl5b3QCCo96pokOZ098K9CdZ/OEtJQPdqxJ9f0W1BUfWKbpPcLYe7sI
	 sfaM+o8yHM7CjekKFvcEHqjxYL4H+ukUGD2MOG9Ji5rPOpU/GSBYwf9GsfKf/b5K0ksOq
	 YfteUL6a0UgaWTtz6s8HeXjGBQeWpG10Q2tHzegLeFCBtfpPmzzYhnVaSXp+Ilmzh1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtm8t3TP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340791;
	bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=NgPAbwvper4jRDVGhrxMuFl9baEJtGWONeIYHGAb1RaF1Ey0GPNXBr0MHIg6d8H6I
	 DkDisz6X10eXR7HX1TKTnRtJ8TXdcu5y+WYZURtoqQqXQ6fkA5tNdPwDTN4CMQqOes
	 LXw+ooELymwAZt3YYocBSDwz0J/ekJuvOKzRakqmowgC6t8JyssiElGri6E95+IpJR
	 YPOvqgnFDmXfYjqmD6PxlvXGTVxawhYtr1QFkI8OXDW9sN/z5AZFBhfNwhUsW6Opat
	 bYkt6zB7xo8oJRSwzTcUJkln1Izi2jlxJUF31eQlVV5AWTu5W+5eE/J359dprZLrdm
	 B9i+W4BsDWDYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5FD0810A6;
	Tue, 15 Dec 2026 13:19:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EF44105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9038D80806
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DEMjUEC2gr97 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5DC180AC6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mtm8t3TP
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D5DC180AC6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0652160CE3;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 579921F0156D;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340623;
 bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mtm8t3TPRLaqVhyZagYU7vKC3/2NyoRUvr4QPrOpXJUMU8VkGoJWTBXzL7GOuLYCO
 MR2s1TgJyhJsPzEBpidvPCmH6S0C8/xXICguXKanADH/L620hoWYPEMwBQyTAyukKh
 iYOhqYYzAGGmXj22GLVkXUaF1tM+an9nx1+GakPlpWwg/yekker90skbEmJQyFwEFX
 JbUnT5t5QHGkuDI0STvkt2kzjZirsNXobdThtHzzKCZmrJHlaEJMDD6sFtWcJkC83w
 z0pmPwMGjfNz8lFP48ixAAfL4wUNVRKivNDQWdgwv7LrToFdyQnC/eO0bLSG/dFORA
 TcQsk/My1f0sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D647D54180;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:30 +0100
Subject: [PATCH v2 07/18] test: expo: Test a text object with its own
 colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-7-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2877;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=tjyK/DB1z2uIN1lCm7A0VsnU+hjyheMN4nc05I/Oe5c=;
 b=zNR32pegprX4w3mJpbfUfA8ZywwY4uixtIa3SrGtFNGSiDKF2J6+nLYHDqoV/V3T40dgZNLsu
 3D+X+qrXfg3AGv2D9DNYhZxUoyvSwoG8P0kn7fjhtjgp6i+N7LzYrFA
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

Add expo_txt_colour() to check that scene_txt_set_colour() records the
colour on a text object and that it changes what is rendered.

The TrueType console used by sandbox only supports black and white so check
that the text renders differently to the default.

Returns -ENOENT for a non-box object or an unknown ID.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index db79081a84e..7b7fff9958e 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1026,3 +1026,61 @@ static int expo_menu_wrap(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_menu_wrap, UTF_DM | UTF_SCAN_FDT);
+
+/* Test giving a text object its own colour */
+static int expo_txt_colour(struct unit_test_state *uts)
+{
+	struct video_priv *vid_priv;
+	struct scene_obj_txt *txt;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	u32 old_fg;
+	int default_size, size;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+	old_fg = vid_priv->colour_fg;
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+
+	ut_assert(scene_txt_str(scn, "text", OBJ_TEXT, STR_TEXT, "my string",
+				&txt) > 0);
+	ut_assertok(scene_obj_set_pos(scn, OBJ_TEXT, 50, 50));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* render with the default colour */
+	ut_asserteq(SCENECOL_NONE, txt->gen.colour_type);
+	ut_assertok(expo_render(exp));
+	default_size = video_compress_fb(uts, dev, false);
+	ut_asserteq(652, default_size);
+
+	/*
+	 * The TrueType console used by sandbox only does black and white
+	 * so check that the text no longer renders as it did before.
+	 */
+	ut_assertok(scene_txt_set_colour(scn, OBJ_TEXT, VID_LIGHT_BLUE));
+	ut_asserteq(SCENECOL_INDEX, txt->gen.colour_type);
+	ut_asserteq(VID_LIGHT_BLUE, txt->gen.colour);
+	ut_assertok(expo_render(exp));
+	size = video_compress_fb(uts, dev, false);
+	ut_assert(size != default_size);
+
+	/* black is the default foreground, so the text is as it was */
+	ut_assertok(scene_txt_set_colour(scn, OBJ_TEXT, VID_BLACK));
+	ut_assertok(expo_render(exp));
+	ut_asserteq(default_size, video_compress_fb(uts, dev, false));
+
+	/* the video device's own colour is left as it was */
+	ut_asserteq(old_fg, vid_priv->colour_fg);
+
+	/* only text objects have a colour */
+	ut_asserteq(-ENOENT, scene_txt_set_colour(scn, 9999, VID_RED));
+	ut_asserteq(-ENOENT, scene_txt_set_colour(scn, OBJ_MENU, VID_RED));
+
+	expo_destroy(exp);
+	return 0;
+}
+BOOTSTD_TEST(expo_txt_colour, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


