Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE6B606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uleqiYAf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpxpR+RN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88FE260BA9;
	Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 70vAIckzCWcp; Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C8B2C60897
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340782;
	b=U5kcvvyIoWIZnp+L3vkC5O2UQF+1WOZb2vZ+h7LctKbq87W8QjLlZxMBR1e2OlJxnbfB
	 OD27qBX17yo97e4ZUKqIAXOVXX90NwaTp30DmZRNrgr3dmIUZ3q8GwI/ky62QV0cGs481
	 lKEzOvwsqra9PnwzVtNIr+WwvZCVZWBRG5TF9KOcKpeJMpOtLbzQJBJdgQh/bXA8sIMHW
	 VzbfrHbUjDQWe+bPAALczhncLkaFZoYaQvzCEn20rMtAojXxGS6Pn0luQL534w8l9z1Pw
	 XJ+TsDJZGO0yfFqTXrH1F+ZDAlAuKmAjUkS4UfyjXWbMfXik6QOuErMezHUlfed2U7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340782;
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
	b=Mm/B014FxQZLPW3aY3670QI8yvzOQKfqbPzJ2gm7KbA+a30ccb44JRVfp69xQGwyr8tK
	 rexfopFBuhPltaVTi0cM9A7uYAsWCb7sREuSe971r3Ebi+1wTdfrMJzPoA1lXiZKlFP9/
	 Lw4QiByaNen5SGa33dCjNcJbPSx+jBK6lvQGZ8Wzr6q+23xWC8agOuksiBgk6yRTxneSo
	 Wx9X4cIz65Ol7zx9MKnXFRfSIhJWkaqmhV+icBlCdPL7Fv6df0Sbv2mBN8lA4dACJlsXq
	 UP/cvEIVUuSdlb/BWwH9oOFqFBiGoSFGHQxmBA1R5zQML+Uq192RAuFm+YE9IH71BBA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpxpR+RN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340781;
	bh=1yng6e7dASYWsWcXSjw6FF8HQt9YRNlTTXQde7UizqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=uleqiYAfdWYMdyB0xzUSbwP6JO5AFv4AzqKQAWCUQYH3h/pqd7YrdCjMAtBxV0c3W
	 7rE0UqwKw3Nnob57SlBiv3rY7tgRIW9sJKOl16B6v67CHfzwJzQXLQgTQSmB4LOe0w
	 63CKiacUj4s5fxzsak8BSykRwq+Zo73VCKMGaFiHxOqalrtca2izwOOhG9nS1G+3ev
	 mPm38Jd/UpEEETZio6fWaM6FCKyxEVcBavMxVUzXSYyneXUnOC2xw9v6P/V9SI3KMh
	 pX4qkvUVQYA53aYI81QHzsXT6BSCSKXwhtxRrGNPcVOS0CEC0CTce0m2vbiHUd0gmA
	 oYxw1Nctejxlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C8B2C60897;
	Tue, 15 Dec 2026 13:19:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9521D4AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86E0260868
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZRdNhPtZwyyt for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F0DB608AE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dpxpR+RN
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9F0DB608AE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF51B62434;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AF7A91F01569;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340622;
 bh=1yng6e7dASYWsWcXSjw6FF8HQt9YRNlTTXQde7UizqI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=dpxpR+RNPnSWfNFyvUEiXBLPpLXJS6Ee48o6A/w/Sbbn6RI37OrPfL3krWOn8g6Ck
 U5I1sSpWi3OXdwgPtCKTru5FjR9RFceN+E4XCf9eq1rQZW97S3uc1fP/I2dIKkJTZm
 vTaMoAlZJFPXyYXPRQuTshtLAsbdReEfsFPRcAKMivS3Oq7Qdnd+xKXlkzo3RNMPKw
 4SnwBb1TDNTiU79PyK9T7Xx8ptz/i0ZBT5gLLJW6CoFSXd5BuFy6+WUCtj8R8nuIsm
 767IiQzc7vTFjk64NeCp2Rqg0q37dO8RgAEUx+P1JaZp30yNjLfw9KXU95iGAoK0rh
 hrPCEPOtED1SQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3B91A54174;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:27 +0100
Subject: [PATCH v2 04/18] test: expo: Test menu wrap-around
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-4-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3491;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=UFnmjQ5XFNwskcIkaODo7XYqg8xWzmq57cU94ng/7/E=;
 b=bKF5PDexJJr4LvG136aI5dLGfJ/s6aN9ytmeq1wKpkbJbaRfyzMOa3HybSF2Mzd07IOgWvaqo
 cSYvlRaGzZgBXwQ2CDu/2ZR8VZknJYTB8G/l56Jw5SINXfT+MycFmC+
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


