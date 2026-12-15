Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB7E8606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E9I1g4jE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYKWD0Sg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F13880FB3;
	Tue, 15 Dec 2026 13:19:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7rXjYs3XOYrR; Tue, 15 Dec 2026 13:19:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F30B81013
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340785;
	b=NvX2wjsnW8y5td8oq6V4sIz7iVQCBqhnl4lFVXtfxPJkJEiFdKXAvb5sik2zUjuUsXe3
	 YMzAhj3rTVwzS+/5WtIdMRjTNgs//KL3iwZk08euBWK0sE4pbX67mYqiMKZydNXlNtgug
	 jQ2w8u4/XJ1ueaNp2Dic6iMgg0ZuwIDgNjkCwA451v0lpuhIoW3EYn4Lbh07q/DpZZ1na
	 RLkBUO65z4S0+vUo7FhbQb6v8lN0OFsUy6JOU+ykNWx8l+UcdCIuSzUGBG3APyPJ83Wxi
	 m1fFtdDsABdiOfiKP4si9Ra0Y6HR0JqmKgj+3KUeNXXwfpKQDHXw7pSqn0/ny1fmrgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=uRjMqHOTkxx8MSmemiTr8wsPx9HoD0F8y7bPSoSPS90=;
	b=ErQSrjZLCigSO3hyaaBbugJRR7gymW/jddGG4DrOvcEnpKRXYy9fHX0TMImJ3w5BXEXJ
	 7AfbWuWqa5HXBA0aTRf8FRxQHxjUkk1DEFOaG0SAcQ6Gp39kb/eSRS14IbSYsY5Wjc9Iv
	 LyePj9KKedeo4QExZe2MLvUeRjNFwcoBGkaVamW3rjkWMzxZjbuUlOgwdBBLA53lTxFqY
	 e5Oa6b7Z3XU62upsO115jyJ3BmrYQwZAeaGLPr3UIHR2zNcuKi8eikFrnF3b/3pVkaq0q
	 y/0k4QJyGno9vVwlHCF+P46yjHt4ICzeFhPuylhoWlXUDZTNhQQJVosPYUklXNj8cSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340785;
	bh=uRjMqHOTkxx8MSmemiTr8wsPx9HoD0F8y7bPSoSPS90=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=E9I1g4jEWF/oKmUysS4XmIo57PgEj2SkYrmWPUB6zv1TI7VKcNeK1iwPIors7Oh4P
	 8OhSAOsXxtgQVUESfQvt1d8Pu/Dk8LaDd3tNFBEWx8dASPzTvHD0E8qvT4z5+5UEfR
	 GTLQQjD4WtwsnGyg4Zij/9XeYJpieeIALFiZzUI7B/CpJpEaB4ZxaF98xsXfQYwFrI
	 NR4kTUAS1Yna0MqFZrZohPKDHOJBP5jtUjr9pmifrwtpVL9bam6ofeZd0hyXfQAtru
	 Lvy9tdruprh8ZJJfRJymPoQDyujPflj5e8vYul5cSgJvBufW6I/pA1wOr/pTXNMUsu
	 kWKiMMZ/v1R7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F30B81013;
	Tue, 15 Dec 2026 13:19:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA0F51A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9F0B1403DE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EVEvhn-1tJQm for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9AACF40384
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
 header.a=rsa-sha256 header.s=k20260515 header.b=GYKWD0Sg
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9AACF40384
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1313561E3D;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 11EC11F01564;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340621;
 bh=uRjMqHOTkxx8MSmemiTr8wsPx9HoD0F8y7bPSoSPS90=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GYKWD0Sg+iyPMbsD09Uq/I7MoYqw1yNmqUO7YyToThS2FBdnMTXlpwWAV3d7Ldvd7
 ZC6xV1RyiIVI2LeWxcySCcbkBPQJt/li+odfEIHIklMcmODUSdCkE8WQw2ff186S4I
 sgwh8MrZbwdMWUu1m6kLw+Oev9yddC0TDwT5MQGLfiHmeNB9ZFf/1hT1dul5g0+shv
 ZNkcEkHHiIIzB795YMcsdjt9789aDufCY5BRS3F3/9FzAiFRJras6R1OjLsuL/08fJ
 lVxzwT8hbCNWR8r2ToFLV/acldzTnFNx0fyMjGY77U0erN5fewUbfz705qhDiiBQln
 jAmyufc9WCOoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9305354168;
 Tue, 15 Dec 2026 13:17:00 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:24 +0100
Subject: [PATCH v2 01/18] expo: Add section headers to menus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-1-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=5984;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=GxP/mxvObSdM9I7DkoHUs4AHA0BNgPKq70VbbQKPewM=;
 b=rdI8HdaZAysX0v8n5hD7Nrwb+5aADRRPu0M9P++BW9tBV2Rq3zvTlOS8IA8nlG7TGtlsR+Idc
 QRBcYM9OVyJA+LAJh/c1MGJuY+l3Ku6aJiTmBsVT+HssrAXzoO0JLQq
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

Add SCENEMIF_HEADER, a menu item flag for an item which is laid out and
shown like any other but is never highlighted or selected. A header is
created by passing the flag in the 'flags' argument of scene_menuitem().

Up/down skip over a header, the initial selection skips it, and
scene_menu_select_item() refuses it. A header cannot have a key ID, since
the key could never fire, so scene_menuitem() rejects that.

Move the search for the next item into a menu_step() helper, which also
skips headers. A cur_item_id which is not found is not treated as a header
here, so it is still rejected by menu_point_to_item() as before.

This lets a menu group its items under titles.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene_menu.c    | 55 +++++++++++++++++++++++++++++++++++++++++++---------
 doc/develop/expo.rst |  5 +++++
 include/expo.h       |  2 ++
 3 files changed, 53 insertions(+), 9 deletions(-)

diff --git a/boot/scene_menu.c b/boot/scene_menu.c
index 23404172093..ed20c7bc8f6 100644
--- a/boot/scene_menu.c
+++ b/boot/scene_menu.c
@@ -277,7 +277,7 @@ int scene_menu_arrange(struct scene *scn, struct expo_arrange_info *arr,
 			y += height;
 
 		/* select an item if not done already */
-		if (!sel_id)
+		if (!sel_id && !(item->flags & SCENEMIF_HEADER))
 			sel_id = item->id;
 
 		selected = sel_id == item->id;
@@ -377,6 +377,34 @@ static struct scene_menitem *scene_menu_find_key(struct scene *scn,
 	return NULL;
 }
 
+/**
+ * menu_step() - find the next selectable item above or below the current one
+ *
+ * Section headers are skipped
+ *
+ * @menu: Menu to search
+ * @cur: Current item
+ * @down: true to search downwards, false to search upwards
+ * Return: next selectable item, or NULL if there is none in that direction
+ */
+static struct scene_menitem *menu_step(const struct scene_obj_menu *menu,
+				       const struct scene_menitem *cur, bool down)
+{
+	const struct list_head *head = &menu->item_head;
+	const struct list_head *pos = &cur->sibling;
+
+	for (;;) {
+		struct scene_menitem *item;
+
+		pos = down ? pos->next : pos->prev;
+		if (pos == head)
+			return NULL;
+		item = list_entry(pos, struct scene_menitem, sibling);
+		if (!(item->flags & SCENEMIF_HEADER))
+			return item;
+	}
+}
+
 int scene_menu_send_key(struct scene *scn, struct scene_obj_menu *menu, int key,
 			struct expo_action *event)
 {
@@ -401,27 +429,27 @@ int scene_menu_send_key(struct scene *scn, struct scene_obj_menu *menu, int key,
 
 	switch (key) {
 	case BKEY_UP:
-		if (item != list_first_entry(&menu->item_head,
-					     struct scene_menitem, sibling)) {
-			item = list_entry(item->sibling.prev,
-					  struct scene_menitem, sibling);
+		item = menu_step(menu, cur, false);
+		if (item) {
 			event->type = EXPOACT_POINT_ITEM;
 			event->select.id = item->id;
 			log_debug("up to item %d\n", event->select.id);
 		}
 		break;
 	case BKEY_DOWN:
-		if (!list_is_last(&item->sibling, &menu->item_head)) {
-			item = list_entry(item->sibling.next,
-					  struct scene_menitem, sibling);
+		item = menu_step(menu, cur, true);
+		if (item) {
 			event->type = EXPOACT_POINT_ITEM;
 			event->select.id = item->id;
 			log_debug("down to item %d\n", event->select.id);
 		}
 		break;
 	case BKEY_SELECT:
+		/* a section header is never selected */
+		if (cur->flags & SCENEMIF_HEADER)
+			break;
 		event->type = EXPOACT_SELECT;
-		event->select.id = item->id;
+		event->select.id = cur->id;
 		log_debug("select item %d\n", event->select.id);
 		break;
 	case BKEY_QUIT:
@@ -456,6 +484,10 @@ int scene_menuitem(struct scene *scn, uint menu_id, const char *name, uint id,
 	if (!menu)
 		return log_msg_ret("find", -ENOENT);
 
+	/* a header is never selected, so a key would never fire */
+	if ((flags & SCENEMIF_HEADER) && key_id)
+		return log_msg_ret("hky", -EINVAL);
+
 	/* Check that the text ID is valid */
 	if (!scene_obj_find(scn, label_id, SCENEOBJT_TEXT))
 		return log_msg_ret("txt", -EINVAL);
@@ -529,12 +561,17 @@ int scene_menu_set_pointer(struct scene *scn, uint id, uint pointer_id)
 int scene_menu_select_item(struct scene *scn, uint id, uint cur_item_id)
 {
 	struct scene_obj_menu *menu;
+	const struct scene_menitem *item;
 	int ret;
 
 	menu = scene_obj_find(scn, id, SCENEOBJT_MENU);
 	if (!menu)
 		return log_msg_ret("menu", -ENOENT);
 
+	item = scene_menuitem_find(menu, cur_item_id);
+	if (item && (item->flags & SCENEMIF_HEADER))
+		return log_msg_ret("hdr", -EINVAL);
+
 	ret = menu_point_to_item(menu, cur_item_id);
 	if (ret)
 		return log_msg_ret("msi", ret);
diff --git a/doc/develop/expo.rst b/doc/develop/expo.rst
index b94340e9a8d..86c87b3a2c6 100644
--- a/doc/develop/expo.rst
+++ b/doc/develop/expo.rst
@@ -63,6 +63,11 @@ select the item), label and description. All three are shown in a single line
 within the menu. Items can also have a preview image, which is shown when the
 item is highlighted.
 
+A menu item flagged `SCENEMIF_HEADER` is a section header. Pass the flag in the
+`flags` argument of `scene_menuitem()`. A header is laid out and shown like any
+other item, however, it is never highlighted or selected, so the user can only
+move between the items around it. A header cannot have a key ID.
+
 A `textline object` contains a label and an editable string.
 
 A `box object` is a rectangle with a given line width. It is not filled.
diff --git a/include/expo.h b/include/expo.h
index 4dee479e9a0..3127b4fd5f2 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -405,9 +405,11 @@ struct scene_obj_menu {
  * enum scene_menuitem_flags_t - flags for menu items
  *
  * @SCENEMIF_GAP_BEFORE: Add a gap before this item
+ * @SCENEMIF_HEADER: Item is a section header (shown but never selectable)
  */
 enum scene_menuitem_flags_t {
 	SCENEMIF_GAP_BEFORE	= 1 << 0,
+	SCENEMIF_HEADER		= 1 << 1,
 };
 
 /**

-- 
2.56.1


