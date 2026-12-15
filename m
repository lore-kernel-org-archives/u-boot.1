Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0118D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SFFaV4Ax;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVPUcvBI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C18BE80F89;
	Tue, 15 Dec 2026 13:19:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UWSN0Xa69hQb; Tue, 15 Dec 2026 13:19:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E66B7810A2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340789;
	b=iGbubuh5jJM4oi5mv+kCZ5Yu8EKycByogOEGrM/sYFVjrSE7tSTxxlfEN/qr8I/wSzxH
	 7JhwDN95+Y2v1DUtaJoqbrctwfxL6kHVQ0cJDUw3p0nJdWXHmCURLz93ve/guosQ0koON
	 EAoaQsrDdHsytKDoRqPcNLqUnghOWzE24POp7fHhP4/MtLWBVSaHcfocalUdvh76BwNi5
	 sv6wrynWSQNFU2oOUU9toa/uwptFBkIABYCD/k7FRcBDIQb4Ud+PMgtqNPXz31UKo34lg
	 xk3Y14wvQLgqgteCiJFNL0F7jeaHLi0wcqGlCfXwTNKf4TzX6pQWgXepSVsuGSfh3Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340789;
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
	b=qloJ8OAGeeaYHetugkNrT2XkNG+unOjtnf5KPsDmk4fa3nqsg6fpPaY2lubAcfNQtq0T
	 GIBA4IwocqTdB9aWIer4lxzwVmh4SPZrIFT3q6184GMyJT9SeFTl3d+RnJrWMdcFbR2yd
	 OZgehXShz/dKDEjsfft+tY4WgQdBz3AX0IYAa6okqs/SZ0Hx4MMVP0dQOR6gOBrouTNSd
	 Z7lStVcgQjg/lXlGNXC3dlRBd/E315x3T3FKGkJWYfNqquFg2m++qoLIXWMh6jeDoihLn
	 DkVjPKUIjiEM6RJYmFIuL9Wlh1rHkjpwdjotG+yor9qpCmWX752bq2xkz2lGoyUnekw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVPUcvBI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340789;
	bh=WfPGhxKAPgQDdpxlAogCDWAn6DXYo2GHDUk4nY8g4xQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=SFFaV4Ax5J793zxc0Rr5L0EBFa/95yVaScmV8gJzPSod9qTFxdDFoJDjnT0gvFnw/
	 KwCnLtdESJMlDrJo37vr8uZHdb++HgD27zv6qcELJ+oA+WnsmzqWhwK+v7ZW7thcJo
	 lmVFJumfPBCwveydmES6vo16wlsprmizPDBfn0r05IynmPie7D6Um4nKsUKr6YDkiL
	 bOwmv8GLnDf27og1fHP712lFYzo438bmZZDlulWmtPMPkcFcZZ4NKXLJvuyaVGP0jy
	 cc1Ebl3YAncrdkvb5WvQAPBBTEKWLz5hbed/ZEeM5J8jJJ1p3Pewvyz1P1xDBznHlb
	 qcrDEBklD/TNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E66B7810A2;
	Tue, 15 Dec 2026 13:19:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FC8613C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 51A1380806
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qr0X9K3HWQWC for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 78226809A4
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UVPUcvBI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78226809A4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 089DE6240E;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 48CAE1F01565;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340622;
 bh=WfPGhxKAPgQDdpxlAogCDWAn6DXYo2GHDUk4nY8g4xQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UVPUcvBI5naV44qEEz9Xjw01LCTkNfInB4df/cfjcl+u2jA1rGOsGNFSat1KDA8R8
 p+aDOY3YfofmDNaFD1NPGf+xvxM10il1UBk9xMhcwwYxyZ1Qv0HsuUJ6nuHJptif2j
 etCB544XsLt1QIDlZacY+VThHV+RWxhld9IzDrHmT+07XqEwO/lovVx0CY/1paHj/S
 DkGDc+X+7YkE5qvJAEkIMeeFczxpzsi/lgH2bONLLR44aYtKIhrQ+PJI00Jbv845u0
 2Yf262YW9/GGowJowj6GmyCmU3IRZZKfXDzi4RM/z+/dvI1p37VH0tNyjN5w4u5hHk
 cmXQvAlTcCq4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C9AB15416C;
 Tue, 15 Dec 2026 13:17:00 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:25 +0100
Subject: [PATCH v2 02/18] test: expo: Add a test for menu section headers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-2-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=4446;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=p9PQ1AkfYJEQlNeMJnfIgN3E7Sl4U7ChBWGI5L0sshI=;
 b=oLLMSabwl3cITlLmrCF4TE1lnl+w1hteUPYTnrpkbSpEO5rsnSsIOUy8UoGUAj4miZyf9Ob3K
 dMRf/eB855FDFZ91cMBTTzlIV+Ew6xsSZNxIHVJam3rqX7B387zyyU5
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


