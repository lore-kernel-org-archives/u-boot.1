Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835F9606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=V9acLS1c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loMUfZRD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EEE58116E;
	Tue, 15 Dec 2026 13:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dr-K_dnMw7pK; Tue, 15 Dec 2026 13:20:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D5E08114F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340805;
	b=gatOeIyg7WbJjHdZ9QZM1zeXcvUnuBDY1VQISueDnlxXnRHKJysSw9qmQtTp94dv87RN
	 voI6MmAVCIikoPt+o+lotRduV/EW0netoRazw1yOpwWZsUiWBZrQ0xz+wQAG+IX0CNbJ7
	 dhEw0FURUzkqSJtD+Eb/Ff0Uygr/YTnXIku1o3Rezmbj8VMonYVxHxlZ9GZeeTkgwmY2z
	 uHSvQ1UqKCFt0MsHP+qNvb/eWHnUkklWgbivldkODEfvjucD3TPxaKM1MdibeglTlMsxd
	 0zlWt8K9SaTM0g2sWfC9MI9anMbHz1kPvDQJXYk7ElapOk5nLn01eB5miMUIiIJ1tUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340805;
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
	b=gM/uKPROjZ159ixi2N4Bs5tK8PIxgITJLz8M9C57YkbZ9vo8I8t+36KLwNG63kzyrD51
	 DQwnuTlyN+fzhQiAi9QtCdlumWDDM/f57czNvztRQ1LCmYDtS8/aBWKDi+LR7R3F8d9aE
	 F7aK2V/srg7KgAwmMwQCwsfQxkRdEgmYs6DQD2cX8wuq9qm8DTxzboCq7OWLFEyBaGY2o
	 eUPiW9bwCGuNU6wBJ0NsOfsZGCyDkG1vuI5hqkaZlUQrb2EgB/BbzeIQUi6biQ2PrjTud
	 p//7XaTNP0z3UnllEOBawZlU2+CMSTmhnCC0weozWnPZM/x0lA+9noju6KmsbUZE7CA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340805;
	bh=XsRwW+e39Ld0sKrTl8EvxSzmWA5cJX3UJDNNx8RTp8k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=V9acLS1cbuakbcg/5aqOLNPb56cGouPYmw9dyrQ/wGW18JaPR2jehYQr8tfMcdRqf
	 mdcwf/Vo9Y6B4YvXHJ7k/eo5ev7n2kDdmEDZxY6iRGNQ829aLRxRxlfaNpgKHYwElx
	 dD7armz1uar/GrzwISXugTWF41K62aFDiwZqxL9rHBHmhzxdjz7l1UM4cyDDLUkuNz
	 VwcNXnuEAIH+fCT9Wyio83j75XJccBm5vv2B1OC8LXBcANFJ3NNomj8kZA/GQqtmT+
	 t6U4JkcwCLB8F9mTotThLav72Ain+AgPpStcld0ItyTJH9SrzIvnshG6GU8f3kOEsd
	 F9jky1rZg/jlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D5E08114F;
	Tue, 15 Dec 2026 13:20:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5418F105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 394A840384
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aN9CUDYb0Vte for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7038E405A3
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=loMUfZRD
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7038E405A3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4427F62438;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 84AE21F00936;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=XsRwW+e39Ld0sKrTl8EvxSzmWA5cJX3UJDNNx8RTp8k=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=loMUfZRDc+3kXwyPBDdIXOmGAcUbIeEsorchNYr71zEiE01MjSKOxeRA2/gbIMLX2
 n8NodMejMmXg4AmocQ7d2IDrnMVReX6XbcpbuZoXtTvjTXqLCewnNyVMimPbOiLmwy
 72raErf8L82NfOJR2t4MGtAjKODIP9qmQi5hQMvnWzScYouE3UE32rNGU08oZYmIBF
 0hDQnHNMthDa8DtjjZC/bt5oCQDQMGzPxbV2OAG0wNdMTJ+1TcVFXwLs77tqC5eWeI
 KPNUjxu8lHyRsxvPhm5/OZdxEJsU/pTinpFs63zycpN1opZbJY/haVNTeRjp4FbTko
 Mkb44PA21abqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 14D1054194;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:36 +0100
Subject: [PATCH v2 13/18] test: expo: Test setting the highlight colours
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-13-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3156;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=PbPAyIWThy9YvPJiVZfnYnjiqMIYIIiRMtebDoEtDOk=;
 b=SwhvJjfHACXM7o44CxlWqYD7sVJ4x9sjDCdJQt+KzKQmRE/RM1+WckeGrgrg/YCJaVjKRfuk1
 RYtkTInDrJXDnbdYEupMR8DyzrEpFIpvErCvUYdqxADpT+Tm44Fnl2a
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


