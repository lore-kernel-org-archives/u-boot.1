Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D608606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wIxtEydw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbvFadDG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 130396063A;
	Sat, 19 Dec 2026 14:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4w9Eo8Rjp7ct; Sat, 19 Dec 2026 14:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B4436065F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689440;
	b=GWLOCgw+4gIq2n0vY2mecd8lKHOCga3+M2qb2eerCd3KeCtUJTTllwN2J9jhxv2Bo2x/
	 Ed02bzzxQ1UwdREgi7RgvLdYfpoLOWldD3cZpkjC9EHfQp0IRbRq8YALJ9vIAq4ko7Dl2
	 Sduonwxm9b41HC4BIUQYxPLhT/9p/mh8bMcj8XpK7RIg0JTF7imOtzVZoloLGDcMpv7u/
	 tTwzIg1FLOX8228XoZKR+JkwgYV1MsSTRFkXTjgkwMbY6CWC4+MSCkjARxJ+X5yMNDPPS
	 DY/DsyJ9HPIZ8MXhgtR/Du5EGatmXM93gCTvg0o9rdO5DXApKfvmLfqKnfXD/nIM0ZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=1yng6e7dASYWsWcXSjw6FF8HQt9YRNlTTXQde7UizqI=;
	b=aWpplnwX+EcpwPOKefsJDbiwPp1dbJ1HT+Bp4whZv5Vci5XklU1QQCIUxTxQ7DWwnLat
	 rKuULoVKKoLcDe19rycNhouCr6RyUIeLGPhOFMOjnGW1jvxjyWaXuT1+j16ORhT4gajTB
	 75lnquYg9AfvgwPKdT2Vkf4LL4xznsOA+i40fID2q5qVo07j0Lv/nY/QM8vGG3Ts30+aS
	 RSkLpTvM1/wiDpG9q2VpUgDhQ446iPSsiS/xQiat4yL7KvSFhXYhfZXaAiW1J8bpQElYg
	 DjKGPnhBKD41EJZ88BojnqKrdJqwgwPp5GD8M1oPtrA6GhnP0b9REhsOa949a+bFBww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689440;
	bh=1yng6e7dASYWsWcXSjw6FF8HQt9YRNlTTXQde7UizqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=wIxtEydwOrp6YJZn26Oeo1XjwWoWcUL5OfolErhW1WPqBNBfYvJ5bQ24v+gcJKWmy
	 gundE7JOBza9/GybUI6y/PuaZgp5ppx7zL6Z1Et4EPf0GsR2pkhkuN8GV8EqECtC+5
	 6SlECONxsj+LvVKmwVUGyNjQtYhjhl0AALrXJbnkFxo4Fov6brQW6EvJpCCZP07Fp7
	 XAdDaGtn4Ozv8IgfwPp98H8zLiMMK1m8tXad5IS5DobeDanPYPO3Pv2SZdC3PEYZWc
	 VqPSr9FHBtemz3WZTIjHx7Go9QRHFcN+lApqc/0YNYo39LZbrqEATtB2GdsmmkAPTX
	 4+nbX6k1GWGjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B4436065F;
	Sat, 19 Dec 2026 14:10:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EBF031A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D137D40087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id doNySyNq-SwP for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2C7D140063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nbvFadDG
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2C7D140063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6110A4378D;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A7E211F000DD;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674369;
 bh=1yng6e7dASYWsWcXSjw6FF8HQt9YRNlTTXQde7UizqI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=nbvFadDGV8XopTgsJHgYakzWJA3h4vcQUqJRWhuKYeuXDAIWyI9bAVr/OicholGkm
 n36/re/9qNzgDPZHqRYFHPH+hSPjfN9V2sng2B0jQyPGzUw+m+pzwBfttik5nuhM/e
 htPC+zs3bihVTFX6oBR6SI1ROy/s7v6zO5O0ShgPZj5pq7XkFlzvUcJK9qtnSfdFa1
 6uvJJ5daWQGk3zcbTHCPEwPnH7I6EFkB4tlmZ1rbd3sfpHEUkPYR9dQPTTSqBxssVG
 zppiUq5hbb6xc+ItXhxpR4ES0JahCnCDzizOkGNkWvIGXjkWzo8QSAAHMvydCfo1Dy
 307LFeudmdHFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 366DC557C5;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:22 +0100
Subject: [PATCH v3 04/19] test: expo: Test menu wrap-around
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-4-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3491;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=UFnmjQ5XFNwskcIkaODo7XYqg8xWzmq57cU94ng/7/E=;
 b=Ug/dOwC/A77GoKDu+4t2zm0l7Dc1Y+hDMATMu+FYbESH0m3MAvDY0WbPjIQcpychNp9igy1Zh
 +aNU1+CXlu7C/9HtJpxotPDHTBuOGTQzMetRjaYrYz8fTQ5Yd85lgyy
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:37 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add expo_menu_wrap() to check that the highlight stops at the ends by
default and that with wrapping enabled skips the section headers.

Check it's also skipping the section header and that scene_menu_set_wrap()
returns -ENOENT for an object which is not a menu.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 71 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index 4768cb96ecd..db79081a84e 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -955,3 +955,74 @@ static int expo_menu_header(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_menu_header, UTF_DM | UTF_SCAN_FDT);
+
+/* Test wrapping around the ends of a menu with up/down keys */
+static int expo_menu_wrap(struct unit_test_state *uts)
+{
+	struct scene_obj_menu *menu;
+	struct expo_action act;
+	struct scene *scn;
+	struct expo *exp;
+	ulong start_mem;
+
+	start_mem = ut_check_free();
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assert(scene_menu(scn, "main", OBJ_MENU, &menu) > 0);
+
+	/* header, item, header, item */
+	ut_assert(scene_txt_str(scn, "h1", ITEM1_LABEL, STR_ITEM1_LABEL, "A",
+				NULL) > 0);
+	ut_assert(scene_menuitem(scn, OBJ_MENU, "hdr1", ITEM1, 0, ITEM1_LABEL,
+				 0, 0, SCENEMIF_HEADER, NULL) > 0);
+	ut_assert(scene_txt_str(scn, "l2", ITEM2_LABEL, STR_ITEM2_LABEL, "B",
+				NULL) > 0);
+	ut_assert(scene_menuitem(scn, OBJ_MENU, "item2", ITEM2, 0, ITEM2_LABEL,
+				 0, 0, 0, NULL) > 0);
+	ut_assert(scene_txt_str(scn, "h3", ITEM3_LABEL, STR_ITEM3_LABEL, "C",
+				NULL) > 0);
+	ut_assert(scene_menuitem(scn, OBJ_MENU, "hdr3", ITEM3, 0, ITEM3_LABEL,
+				 0, 0, SCENEMIF_HEADER, NULL) > 0);
+	ut_assert(scene_txt_str(scn, "l4", ITEM4_LABEL, STR_ITEM4_LABEL, "D",
+				NULL) > 0);
+	ut_assert(scene_menuitem(scn, OBJ_MENU, "item4", ITEM4, 0, ITEM4_LABEL,
+				 0, 0, 0, NULL) > 0);
+
+	ut_assertok(scene_arrange(scn));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* only menus can wrap */
+	ut_asserteq(-ENOENT, scene_menu_set_wrap(scn, ITEM2, true));
+
+	/* by default the highlight stops at the first item */
+	ut_assertok(expo_send_key(exp, BKEY_UP));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+
+	/* with wrapping, up goes to the last item, skipping the headers */
+	ut_assertok(scene_menu_set_wrap(scn, OBJ_MENU, true));
+	ut_assertok(expo_send_key(exp, BKEY_UP));
+	ut_assertok(expo_action_get(exp, &act));
+	ut_asserteq(EXPOACT_POINT_ITEM, act.type);
+	ut_asserteq(ITEM4, act.select.id);
+	ut_assertok(scene_menu_select_item(scn, OBJ_MENU, ITEM4));
+
+	/* and down from the last goes back to the first */
+	ut_assertok(expo_send_key(exp, BKEY_DOWN));
+	ut_assertok(expo_action_get(exp, &act));
+	ut_asserteq(ITEM2, act.select.id);
+
+	/* make the last item a header: now only one item is selectable */
+	ut_assertok(scene_menu_select_item(scn, OBJ_MENU, ITEM2));
+	scene_menuitem_find(menu, ITEM4)->flags |= SCENEMIF_HEADER;
+	ut_assertok(expo_send_key(exp, BKEY_DOWN));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+	ut_assertok(expo_send_key(exp, BKEY_UP));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+
+	expo_destroy(exp);
+	ut_assertok(ut_check_delta(start_mem));
+
+	return 0;
+}
+BOOTSTD_TEST(expo_menu_wrap, UTF_DM | UTF_SCAN_FDT);

-- 
2.56.1


