Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186FF606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VY2V+JW1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APn1mqlh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E401E82181;
	Sat, 19 Dec 2026 14:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iABB_gx8C32G; Sat, 19 Dec 2026 14:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2447882192
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689442;
	b=Ed4n/pGoY4Kzks1sRrfu1ewtMd+M/2hRRpYeNIDIh4qnJTFgVYIYwn9i3wMl0GSfHAen
	 LEzWxVihuKkXqMxqRVviNKjBrh5f+lCyOlmi95naPLHZdHj8vywGAp9gzG/Q5MXWhEf6N
	 AUgz8lhx4xuwhNlRzGGeB8xt0Bm046WeF2hnkaqAe8AuM1u90u6YMdvIM+coq4f9/cayB
	 Xn/a2b2augwwU+PHXI9RL4QfqTwBK8ZW0VoaP6Zph2wPxqktgjdTi6Y2A/bOLfi2vlAXO
	 I4tpmSpdbSrGxox3rXGcv9KJJcz19G+f9NAvpMceRxD+xwnJKxtn8+/BDplTTjdB+Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=WfPGhxKAPgQDdpxlAogCDWAn6DXYo2GHDUk4nY8g4xQ=;
	b=eS4BWQhZktYwO2wFA2B85V60EbUD8vOXZ8APfv9rCIZ2h7n/zjgPefP5yMdj2lUI8ahy
	 s8iIOqXWCaa+7WbJbE9Lq3tCYY4X2Iyw5hylbhuNCeBflzeizJBWJ3Y2uOzkpkAMwZTsf
	 cm7AeKLNL4IiQ8N29/qh7bLdij0SV/EcHj5fmXwigR4R/MkV3jCuZpjxlteltc9MOXY9B
	 B3YC9hlpsSAYM6h6T5GwsKIr/DA6xWmSQQVrrqea/2f0JO8AWOHl+kGGfEVc7gSdZAuHw
	 b3hvMmSlnxgPD+hV3F9/lc9C6K49JT2wLSJvLC2ptaEwklmwG/rjS7Mr1xC6sC3Bs5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689442;
	bh=WfPGhxKAPgQDdpxlAogCDWAn6DXYo2GHDUk4nY8g4xQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VY2V+JW1Qa3Lejz4LLFhBlopXzpO7RWE3iMMt4hDZK2eDtZwHiGvzxzVutOKgBatq
	 aGKzdqRwp2FAhdLv94EJgs/9VGjzVHzBWEO6bcbw79+NEuBFJhyt84gobRCNCBeBmF
	 rQm/T0sfvCG/G4bhQXoVjccpj2K8yQQjRhJBvDlHqMXgmEywFMkdui6x22KX7syfnA
	 pjcrNmVzzCpCasW87d4Ve6hO5svXo9tD0A3n6ZeyQ4DJG0vW92Pg8sCQSyG4T0HEzn
	 CsOFBeoL2K5SDa18c236hlkeps+kx3xHjCvzP6tyQo/rmENvLHsa7A6IP/gV45gboH
	 TYqE2LhDeYzRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2447882192;
	Sat, 19 Dec 2026 14:10:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FD3F1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0130C60679
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vz2pHXd0s9uu for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2ED7460675
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=APn1mqlh
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2ED7460675
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 433EA447AE;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 37C0B1F000DB;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674369;
 bh=WfPGhxKAPgQDdpxlAogCDWAn6DXYo2GHDUk4nY8g4xQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=APn1mqlhHJvFa1o2nguvAmRepPdeKEw6nHGYFrqHd+bUjQR9AWu3qtdbqSRJNRoKI
 5LQkl/i5l50CurELs+kj1GetXWiI1TnRZ/s0bXw0PtF0f4AEBJCXWXUDb7a6Uhv9d7
 QNRjQC/7/VD0XZPvdlZ0RB8M2LrzUr4YrRjhXKpKhEOXBuQ8VsHKAnMRn4VtvYs2w7
 pifpGgBV/6AG+yy6TmyqJgm8X//gXR4BIXosvyYAxsmd27IkS1vWZWf12sn5tiRxwH
 ZSoDQhdoI3Wb63C9SiLx9UK7y2xMB010+nv345h7niNZJ96rtx/MepUomL9cxRe4+U
 S2nxJ5quWKNrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B9EF9557BD;
 Sat, 19 Dec 2026 09:59:27 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:20 +0100
Subject: [PATCH v3 02/19] test: expo: Add a test for menu section headers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-2-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=4446;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=p9PQ1AkfYJEQlNeMJnfIgN3E7Sl4U7ChBWGI5L0sshI=;
 b=v0WkHnLa/sMotCYAvOIkPmrhA1YTLWQfa04MDJYyWlkiZq7/SeLpCTbxsD/uN+Budg5nXpdE7
 rwF6tEmXRzTBEKAz3tsUcm9rph8QGQpP8UAiQpEzR5y7XL86y7ghoOd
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

Check that up/down and the initial selection skip a SCENEMIF_HEADER item,
that there is no action when nothing selectable is left in either
direction and that scene_menu_select_item() refuses a header.

Check that selecting while a header is current does nothing and that a
header cannot be given a key ID.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 98 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index ddfb739f9cf..4768cb96ecd 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -52,6 +52,10 @@ enum {
 	STR_ITEM2_KEY,
 	STR_ITEM2_PREVIEW,
 
+	STR_ITEM3_LABEL,
+
+	STR_ITEM4_LABEL,
+
 	/* menu items */
 	ITEM1,
 	ITEM1_LABEL,
@@ -65,6 +69,12 @@ enum {
 	ITEM2_KEY,
 	ITEM2_PREVIEW,
 
+	ITEM3,
+	ITEM3_LABEL,
+
+	ITEM4,
+	ITEM4_LABEL,
+
 	/* pointer to current item */
 	POINTER_TEXT,
 };
@@ -857,3 +867,91 @@ static int expo_test_build(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_test_build, UTF_DM);
+
+/* Test section headers in a menu */
+static int expo_menu_header(struct unit_test_state *uts)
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
+	/* a header cannot have a key, as it would never fire */
+	ut_assert(scene_txt_str(scn, "key", ITEM1_KEY, STR_ITEM1_KEY, "1",
+				NULL) > 0);
+	ut_asserteq(-EINVAL,
+		    scene_menuitem(scn, OBJ_MENU, "bad", ITEM1_DESC, ITEM1_KEY,
+				   ITEM1_LABEL, 0, 0, SCENEMIF_HEADER, NULL));
+
+	/* the first selectable item is current, not the header before it */
+	ut_assertok(scene_arrange(scn));
+	ut_asserteq(ITEM2, menu->cur_item_id);
+
+	/* a header cannot be selected directly */
+	ut_asserteq(-EINVAL, scene_menu_select_item(scn, OBJ_MENU, ITEM1));
+	ut_asserteq(ITEM2, menu->cur_item_id);
+
+	/* down skips the second header */
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+	ut_assertok(expo_send_key(exp, BKEY_DOWN));
+	ut_assertok(expo_action_get(exp, &act));
+	ut_asserteq(EXPOACT_POINT_ITEM, act.type);
+	ut_asserteq(ITEM4, act.select.id);
+	ut_assertok(scene_menu_select_item(scn, OBJ_MENU, ITEM4));
+
+	/* nothing selectable below: no action */
+	ut_assertok(expo_send_key(exp, BKEY_DOWN));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+
+	/* up skips the header again */
+	ut_assertok(expo_send_key(exp, BKEY_UP));
+	ut_assertok(expo_action_get(exp, &act));
+	ut_asserteq(ITEM2, act.select.id);
+	ut_assertok(scene_menu_select_item(scn, OBJ_MENU, ITEM2));
+
+	/* nothing selectable above: the leading header gives no action */
+	ut_assertok(expo_send_key(exp, BKEY_UP));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+
+	/* selecting a selectable item works... */
+	ut_assertok(expo_send_key(exp, BKEY_SELECT));
+	ut_assertok(expo_action_get(exp, &act));
+	ut_asserteq(EXPOACT_SELECT, act.type);
+	ut_asserteq(ITEM2, act.select.id);
+
+	/* ...but selecting while a header is current does nothing */
+	menu->cur_item_id = ITEM1;
+	ut_assertok(expo_send_key(exp, BKEY_SELECT));
+	ut_asserteq(-EAGAIN, expo_action_get(exp, &act));
+
+	expo_destroy(exp);
+	ut_assertok(ut_check_delta(start_mem));
+
+	return 0;
+}
+BOOTSTD_TEST(expo_menu_header, UTF_DM | UTF_SCAN_FDT);

-- 
2.56.1


