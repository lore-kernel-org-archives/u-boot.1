Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8490606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GXQa0V7y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZ5aGt8W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB67D81157;
	Tue, 15 Dec 2026 13:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1bqM54EaKyqG; Tue, 15 Dec 2026 13:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 443A0811D1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340807;
	b=T9kKAfanFsU/jBq33uBCbvkLiRHz7vpepDcVbzlvYnX0cdycn5kjPNigVs3J5SNVl0SB
	 KDEz8r8Wk0S8WnTNzJbahwu6f42aXUJgj246LmpNRXh0SNMjiVFJSG0ttPtbGRNLweG4g
	 LHh70l4keNvsSoCkOx4wUxrk7mL8UbdVSYgwGLICQ+MY4cLixhwK+vTb2HveiaifH+MBr
	 XgNfwMC2XjKXvbuClnkytnN/0dkmwvMMhYJrCoxXvixUeAO960BkorXP6EjblsDuNw4Za
	 P2Pe2r/z3Q4axYuu5VLlsBAMGPRNruAHQqF3q/21IRV7TPcN5HtykBy0ylKy/Wjq0Aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0btDc2zfW9TezTDnt6fv7Apol4c5Kxa/agHKYSSMNaU=;
	b=pTYlA+4VCCkae9ORfy9KOWY8J11nrQuWKV2gnTY+ykMeayLzL+9zeWEKDrW5F2GtJYL8
	 grTrFh7lU9+N9UMpEu2p6oAJfE4RYpzMGE3YRlpZR4l6xJvV+DWObmFAfKnf5WLzGSy9n
	 ncDWZFMctvWPgZJPJJWYvyfpEX6Xnj4uqUMIwxBZyswAVKJQ5mNdLPShLJSvVVa+o0qRC
	 pwTFLJtKzY93MnYdKSwuWCJ/d++uVzCLxU0ckmg2gkFW/bp6iO9sRYKwrDlDzLKpdbJsh
	 HcoLEolIe3afQOW7PUF/CbQZA12gJ8vU5IbuVG8NTOXlREUZ6LSyzkYwHJf2laonkVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340807;
	bh=0btDc2zfW9TezTDnt6fv7Apol4c5Kxa/agHKYSSMNaU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=GXQa0V7yab0z8MjYKDjtL7BRjjWsJ5Nm6j0xO/vQWjosuBVWrF8BMSMQ82FoeDQub
	 s8KLLsMbwTS+JdCaq50CaifagSW0x5FPhFwfnu7XcPVjvT7kjwidIRvsPa5SGcAuOw
	 eMjbSye0q2PspiXyq0QZ5rdPPLh1MjGrf84pIkVlssfTtWXUWE5u1v96q7d2ouNB5+
	 4508W2Ei8QzKF1gyrp84AZIsoP51uvH0lVYYLG34Ia3tnzv3kpSmOqAfKYmEMGDZbs
	 TySmiGNaFQ/CdVr3oFa++/u+CkP95avP8ck+CA6swamTwAsyJGEe0xNnI0r3bUaLB3
	 Vd+5z0At/bc6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 443A0811D1;
	Tue, 15 Dec 2026 13:20:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8912B364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 86F1140ADE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zq8ARsSbXm-U for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D223440ACA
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
 header.a=rsa-sha256 header.s=k20260515 header.b=RZ5aGt8W
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D223440ACA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53F2944311;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1DF391F01567;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340626;
 bh=0btDc2zfW9TezTDnt6fv7Apol4c5Kxa/agHKYSSMNaU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=RZ5aGt8W8Z6EWyQZcGVzDAnfTerGiA7tVm8qh9DGCWmgeVYmG14qW8kFcF/pM6Gkx
 LYX2r4PgXfKr0Zkui13Vg6Mt9QNhfV8aiNrNYgYn2fB/7y5Ljm1g4M5FUezVyjk+FH
 tDTWrfNqSiyIu+uMUi29cSYAGvCUAsI+88dqT/JLgMV0/tlrdLt9BAFQssCuKVJxPG
 zduLhZ7D5NGH2rtVIsG/6A3Wn2JGcqUgZIQ8WwM8ALMhlFQiao+4Y0gdSEN4yOv0Fb
 O6ijPDpK9299iAV6yqfbHQN1Ff5/yMHitawiMGmCkDUoULgcHKjei4DFR7NSklBmul
 xI+OOYCx8Yecg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A46515418E;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:34 +0100
Subject: [PATCH v2 11/18] test: expo: Test a box with its own colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-11-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2796;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Ve/wVNx1VX+rhxBGj2ofFDk2/RL5RloDwuBotswQhZA=;
 b=uFWBONAszcXlC6boxgM8SaKGE3RznFMCJCwOmQTLRQOfVHzhVGWfguM/fCfraUZ5AYCgdzzyh
 A1ZHQfcHfVeCRnidwLkm6PKxI1PeFGSlcY/jHqJel6DNXJdOHqyb/dO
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add expo_box_rgb() to check that scene_box_set_rgb() records the colour on
a box.

Returns -ENOENT for a non-box object or an unknown ID

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 66 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index a895a22b97f..58a7e14073c 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1145,3 +1145,69 @@ static int expo_txt_rgb(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_txt_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Get the value of a pixel in the frame buffer */
+static u32 get_pixel(struct video_priv *vid_priv, int x, int y)
+{
+	void *line = vid_priv->fb + y * vid_priv->line_length;
+
+	switch (VNBYTES(vid_priv->bpix)) {
+	case 1:
+		return ((u8 *)line)[x];
+	case 2:
+		return ((u16 *)line)[x];
+	default:
+		return ((u32 *)line)[x];
+	}
+}
+
+/* Test drawing a box in its own colour, as used for a horizontal rule */
+static int expo_box_rgb(struct unit_test_state *uts)
+{
+	struct scene_obj_box *box;
+	struct video_priv *vid_priv;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	u32 colour;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+
+	ut_assert(scene_box(scn, "rule", OBJ_BOX, 2, &box) > 0);
+	ut_assertok(scene_obj_set_bbox(scn, OBJ_BOX, 10, 20, 200, 22));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* the box is drawn in the default foreground colour */
+	ut_assert(!box->has_rgb);
+	ut_assertok(expo_render(exp));
+	ut_asserteq(vid_priv->colour_fg, get_pixel(vid_priv, 100, 20));
+
+	/* a different colour is used instead */
+	ut_assertok(scene_box_set_rgb(scn, OBJ_BOX, 0x30363d));
+	ut_assert(box->has_rgb);
+	ut_asserteq(0x30363d, box->rgb);
+	ut_assertok(expo_render(exp));
+	colour = video_rgb_to_colour(vid_priv, 0x30363d);
+	ut_asserteq(colour, get_pixel(vid_priv, 100, 20));
+	ut_asserteq(colour, get_pixel(vid_priv, 100, 21));
+
+	/* the box does not extend beyond its bounding box */
+	ut_assert(colour != get_pixel(vid_priv, 100, 22));
+	ut_assert(colour != get_pixel(vid_priv, 100, 19));
+
+	/* only boxes have a colour */
+	ut_assert(scene_txt_str(scn, "text", OBJ_TEXT, STR_TEXT, "my string",
+				NULL) > 0);
+	ut_asserteq(-ENOENT, scene_box_set_rgb(scn, OBJ_TEXT, 0));
+	ut_asserteq(-ENOENT, scene_box_set_rgb(scn, 9999, 0));
+
+	expo_destroy(exp);
+
+	return 0;
+}
+BOOTSTD_TEST(expo_box_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


