Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00B3606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MUPCnVGc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDr+Dq39
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CC90411D5;
	Sat, 19 Dec 2026 14:11:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rGoIHOrZOFHJ; Sat, 19 Dec 2026 14:11:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0284410FA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689467;
	b=X6a5tVt0+COeMp2DgfXfgZN/puOMPsPMMbYTHi09npS8mPx5ZuAauftL+bZb3IOCqvzf
	 sJqE+CSdNPSA7okWrTasiH6ZBmFI4tOOZy9MOWRyRq8EpNXyAXyDYmCP9iwhYwcGolQfa
	 z9bjJY1TYM+1bnYIvwy+Wgcucn7adb3FGLYKaZEZ9MraKrBNMS/WumLX6j83OxzkgiN01
	 bxXrhAA54onTSHRx2YewPOWT72uWKb412MQRBJ4i9GZ1tFDumREtxbzV/tMDLXrPBXX3N
	 1je7r+xvsIqiSiW9Y5jGD3wnub8f1TkFGjOBIE6/LLZ3uk8ODxSzr0Npf2o7UGHhyjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=XsRwW+e39Ld0sKrTl8EvxSzmWA5cJX3UJDNNx8RTp8k=;
	b=nshm4zRguIWMHX/pw8BErVEoPvX1ou4ZENBHOw5hUCkpfl7WBVK2B14MoAnIi9uz+qiv
	 yBgDjtT0q7UN8DSoHRoI9DnRbJASSJzrMJfKcG4w3qe5a5l+Blwnf54uI0O1HGCRVXD+j
	 UFxN562Q5EmFXL5ersRV+Ad6d5klp/fc8IaQeNAPNvPZUYRMUp0v2N4WmEp9IJUsKqWMt
	 e4thV2vebsJwbpRYl/0g36VIuGhamCcM7D3c+WEn7LYw+WKliCGNjqXLxa/SjhVAwChyb
	 TDM1Z5wIQtiuUZOxQ5XKphSlnON0iZGn4cHNrK6+lZcAmZCTZybEjRCxcnYhMG0e/7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689467;
	bh=XsRwW+e39Ld0sKrTl8EvxSzmWA5cJX3UJDNNx8RTp8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=MUPCnVGcMHlMTkWsRuYzGwGCCLaO5Xpzh9bB6DYPGcEAxMTyHOI9o/oxURhNCj8+7
	 8GOHey+GRJfwfylc6QjJazND3UrIFW6Qfq5MiA5HWvvQg4O8W0qRDFlV+yNj9cAdD1
	 Y7J+7svDS/s07Srpbix08UD5DfrkdSY2KhMUEMuJWgC+ys1N43pHepdwl+ayL1iS2G
	 bJF4Kx96ikscCD8geh3dZuQNtcTEuFmTg1lOANXWzNG3MrVgx+is/A6n7j2ckBKEpQ
	 at6iU636Qca75UIyIYIP4XalJisNNQq2u+/JsHv5RM6qWEpaI8wQEV6EeAlcBqDbFb
	 YvH1wOUFN/2ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A0284410FA;
	Sat, 19 Dec 2026 14:11:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D6491A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8DC9D40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id II5rGhDpLbsU for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C4D924007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=JDr+Dq39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C4D924007C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F2602618D3;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B1C151F000D9;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674371;
 bh=XsRwW+e39Ld0sKrTl8EvxSzmWA5cJX3UJDNNx8RTp8k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=JDr+Dq39wYt5EPWQCWod112s8FCNnXHK4HcJnpJfOYf/NbRF9m4fSn1Ty4anexgBA
 zPWbJAy8Qfa3AVT2+iNiFyYEpQVqzS88+jSBaxsph7McRjRrHWGRfL3QYlTyjUmDK0
 lYYSgd83VA07U13ElJNE9nFyGKaECgZlZBONnFC02EYF7Hu7J0UY08Bs3fIr6isp1E
 nBePNrJ5eG0SSzw6WI53BqnkaWZ54eWcnzF7PnwPE8l7O4zz0alN+0GI/6UM8PUHG+
 9UkVx3pCRQMBfrBy+AWHZq0V0M9VGbuvd/0UQ4wOW71/q3i2YA0udDB6iP3MCzB02d
 MKnwaPt24QLzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 41F29557E4;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:31 +0100
Subject: [PATCH v3 13/19] test: expo: Test setting the highlight colours
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-13-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3156;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=PbPAyIWThy9YvPJiVZfnYnjiqMIYIIiRMtebDoEtDOk=;
 b=xelR+DJ5LxbxbTgwSAc4AcGIpiPifi/wKqPFE38AFgYiLd7vUP7ZnZu2ZCdee/MqkWovTcbGC
 up9CLU0fGGqAaFuICRDgPmq6UqHW/Y8X22xhUrbTM9+Ov4tj3eYmfIq
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:38 +0000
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add expo_highlight_rgb() to check that expo_set_highlight_rgb() records
both colours and that the highlight bar of a selected menu item is drawn in
the chosen background colour.

Check that rendering a menu with a highlight leaves the video device's own
foreground and background colours as they were.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 67 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index 58a7e14073c..48284742b08 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1211,3 +1211,70 @@ static int expo_box_rgb(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_box_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Test setting the colours of the highlight bar */
+static int expo_highlight_rgb(struct unit_test_state *uts)
+{
+	struct scene_obj_menu *menu;
+	struct video_priv *vid_priv;
+	struct scene_obj *obj;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	u32 old_fg, old_bg, bar;
+	int x, y;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+	old_fg = vid_priv->colour_fg;
+	old_bg = vid_priv->colour_bg;
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+	exp->show_highlight = true;
+
+	ut_assert(scene_menu(scn, "main", OBJ_MENU, &menu) > 0);
+	ut_assert(scene_txt_str(scn, "label1", ITEM1_LABEL, STR_ITEM1_LABEL,
+				"Play", NULL) > 0);
+	ut_assert(scene_menuitem(scn, OBJ_MENU, "item1", ITEM1, 0,
+				 ITEM1_LABEL, 0, 0, 0, NULL) > 0);
+	ut_assertok(scene_obj_set_bbox(scn, OBJ_MENU, 50, 100, 250, 200));
+	scene_set_highlight_id(scn, OBJ_MENU);
+	ut_assertok(scene_menu_select_item(scn, OBJ_MENU, ITEM1));
+	ut_assertok(scene_arrange(scn));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* give the label a size, so the bar has some and pick a point on it */
+	ut_assertok(scene_obj_set_bbox(scn, ITEM1_LABEL, 60, 110, 240, 130));
+	obj = scene_obj_find(scn, ITEM1_LABEL, SCENEOBJT_NONE);
+	ut_assertnonnull(obj);
+	ut_asserteq(SCENEOF_POINT, obj->flags & SCENEOF_POINT);
+	x = 230;
+	y = 112;
+
+	/* by default the bar is the reverse of the normal colours */
+	ut_assert(!exp->has_hl_rgb);
+	ut_assertok(expo_render(exp));
+	bar = get_pixel(vid_priv, x, y);
+
+	expo_set_highlight_rgb(exp, 0x1f6feb, 0xffffff);
+	ut_assert(exp->has_hl_rgb);
+	ut_asserteq(0x1f6feb, exp->hl_bg_rgb);
+	ut_asserteq(0xffffff, exp->hl_fg_rgb);
+
+	/* the bar now uses the chosen colour */
+	ut_assertok(expo_render(exp));
+	ut_asserteq(video_rgb_to_colour(vid_priv, 0x1f6feb),
+		    get_pixel(vid_priv, x, y));
+	ut_assert(bar != get_pixel(vid_priv, x, y));
+
+	/* the video device's own colours are left as they were */
+	ut_asserteq(old_fg, vid_priv->colour_fg);
+	ut_asserteq(old_bg, vid_priv->colour_bg);
+
+	expo_destroy(exp);
+
+	return 0;
+}
+BOOTSTD_TEST(expo_highlight_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


