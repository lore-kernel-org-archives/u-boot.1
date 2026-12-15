Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BA5606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZxDe15dF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b99cfxQP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D44C80F77;
	Tue, 15 Dec 2026 13:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A02W8PqBGIFE; Tue, 15 Dec 2026 13:19:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A5F4581063
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340779;
	b=c9zjpGVTUICyPM+fMKf2I8bsLv9Wr1/MOE526wqbwFAlfy6h8N8FM02PXvaJIM08j6YM
	 va6pLw/Rp+3pYU2nRCixqFeyRe0oGFCqnCSFBTqBgqZzGA+5N98mSc2TrVS3yLyYMx9Mm
	 Auc7YWlrffRy9f4fJafv6XY+kijf9P6ITPlv2kkbsHRF88vEWiMKOdAbNhXqi+/TAAKvS
	 ICznMP0y7/em9KKuBHJi8o1b34rd3RAQt8gEg45kHJqS0K1Gk7Bt88+xeIeTWaA7Hgvz0
	 1T4MDI1mpgoSSLxXgRpuoftjLfoMZfQXp5cbF8CtOq/J4QVv+P0bvA6vPKCwEbNuoAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=BAT9JepW+ir+HMA9zIY25dRwm25exRK+Zet8kR62xM8=;
	b=Qj0LQPw5TDf+LWPtUlhVym4dV0pqtpNHiNzHAlRwKYWt4/Rwcf4TYwEHmJNlAHCnmw5E
	 bAGODe2MKdrkGD33GUhPBUZqQJU4c6D0kPElUbXTQBSS8TVe1OmMPozEXLjCFfZcsiJY5
	 Qzjfms9B1j4r5P+vXdL3IIM2+EGZJvhp6aeA4IYS1jm4FNzWoiOnk01REDUndesWdUxSk
	 sHR67UA0A0BUJdOqOvmtcrM9O7gPoJ2v2kCikpxqoij3PJ+ygjaU5b2FqfcgfgkWwkwFB
	 vugd5/6+HzPzdtkMcITmzoe258DNBTgiocDWVocQORf6h6rCutOGx+lwytXV122Mufw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340779;
	bh=BAT9JepW+ir+HMA9zIY25dRwm25exRK+Zet8kR62xM8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ZxDe15dFn+0u5TxtSqRIDnhIPpAe0yxfmxVjOotmMKvF7lnBIyZ3N2fYof7A0764/
	 bApsVGv21YawFQQ+IgLnOQ715ZVWeibOr4S4pgXwq97UXhDrhzS/SOOzPr7Qt4PqeA
	 GucGFD9U2F8fPozOaz67Qg0WeLvp3qaRYNlub27tWGF5N7unJ5lolv1xfRd8mjqz0E
	 47nO76jbA2RmM5lNrq12F4ePGRgbrZFnhR+umnyqKGcaCfal8oKLoo/XFZ6rxnp/VI
	 vYQkj30ulZZnGuduS/wNHJ13DTDGncZ+JnkSCxMMa6xlv4wrU3rKDyYt+/ZpruWP1P
	 R91nAgebVHPCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5F4581063;
	Tue, 15 Dec 2026 13:19:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84C69F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 679DC608E9
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3EbXeugCPPE6 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D34D60868
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=b99cfxQP
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9D34D60868
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7525C45199;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 78DFB1F01567;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340622;
 bh=BAT9JepW+ir+HMA9zIY25dRwm25exRK+Zet8kR62xM8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=b99cfxQP6d2NKP9lJ7YhdcgNbs22v87iXwFpHyxXZXZYyrziQxtKCzz0LEatp6O/L
 v1cLrQ/3ju1LZVtWB9qjSkHih3DeGVk/ukby00FeCI5TVHj+kBPThX9IYCTy+4DECg
 6noUKCWB+Fcv6RcXxbwrUcN6RPNq3L2oQi86GDM6t1MKTgyHahzZaDnDEj+WlPPGmq
 xipsyTq+eMXn/kWTPWUExm/1q16QGGjZ8FL2v3fAL9YB4hF9OabLjH2CklvSNDQeOf
 iyHerWPpORwMwjfeQ+ExJOPT8iK6bhcFioGBkf2ceOhMIRzft3PlHQSuTmvDkIUChB
 dQGrvFFvCJIag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0782C54170;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:26 +0100
Subject: [PATCH v2 03/18] expo: Allow menus to wrap around
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-3-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3992;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=NgzUxo0tExribITvXSoptgUZf5HoaLLA0GHpDMbPFWM=;
 b=p7qe0XKLo2jcujMcDTTWyGCV5GXPa6i3IIz3Iugcza3BmZukpNZcp0/ieiKC826RAf0AYjiJK
 1jrrwTeJ1iYCtU+1mw7XeGj6HqrFxJq244HlRNFhB1U9lLjdhJ5zCt0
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

Add scene_menu_set_wrap() so that pressing down on the last selectable
item moves to the first and up on the first moves to the last. Section
headers are skipped as before.

This is off by default so existing menus behave as before.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 boot/scene_menu.c    | 26 +++++++++++++++++++++++---
 doc/develop/expo.rst |  3 +++
 include/expo.h       | 14 ++++++++++++++
 3 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/boot/scene_menu.c b/boot/scene_menu.c
index ed20c7bc8f6..772e37ea5be 100644
--- a/boot/scene_menu.c
+++ b/boot/scene_menu.c
@@ -380,7 +380,9 @@ static struct scene_menitem *scene_menu_find_key(struct scene *scn,
 /**
  * menu_step() - find the next selectable item above or below the current one
  *
- * Section headers are skipped
+ * Section headers are skipped. If the menu wraps, the search continues from the
+ * other end, stopping at @cur so that a menu with nothing else selectable
+ * does not loop forever.
  *
  * @menu: Menu to search
  * @cur: Current item
@@ -397,9 +399,14 @@ static struct scene_menitem *menu_step(const struct scene_obj_menu *menu,
 		struct scene_menitem *item;
 
 		pos = down ? pos->next : pos->prev;
-		if (pos == head)
-			return NULL;
+		if (pos == head) {
+			if (!menu->wrap)
+				return NULL;
+			pos = down ? head->next : head->prev;
+		}
 		item = list_entry(pos, struct scene_menitem, sibling);
+		if (item == cur)
+			return NULL;
 		if (!(item->flags & SCENEMIF_HEADER))
 			return item;
 	}
@@ -659,3 +666,16 @@ int scene_menu_render_deps(struct scene *scn, struct scene_obj_menu *menu)
 
 	return 0;
 }
+
+int scene_menu_set_wrap(struct scene *scn, uint id, bool wrap)
+{
+	struct scene_obj_menu *menu;
+
+	menu = scene_obj_find(scn, id, SCENEOBJT_MENU);
+	if (!menu)
+		return log_msg_ret("menu", -ENOENT);
+
+	menu->wrap = wrap;
+
+	return 0;
+}
diff --git a/doc/develop/expo.rst b/doc/develop/expo.rst
index 86c87b3a2c6..413a0192458 100644
--- a/doc/develop/expo.rst
+++ b/doc/develop/expo.rst
@@ -68,6 +68,9 @@ A menu item flagged `SCENEMIF_HEADER` is a section header. Pass the flag in the
 other item, however, it is never highlighted or selected, so the user can only
 move between the items around it. A header cannot have a key ID.
 
+By default the highlight stops at the first and last selectable item. Call
+`scene_menu_set_wrap()` to make up/down wrap around instead.
+
 A `textline object` contains a label and an editable string.
 
 A `box object` is a rectangle with a given line width. It is not filled.
diff --git a/include/expo.h b/include/expo.h
index 3127b4fd5f2..46eb6b8e833 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -391,6 +391,7 @@ struct scene_obj_txt {
  * @title_id: ID of the title text, or 0 if none
  * @cur_item_id: ID of the current menu item, or 0 if none
  * @pointer_id: ID of the object pointing to the current selection
+ * @wrap: true to move from the last item to the first, and back, on up/down
  * @item_head: List of items in the menu
  */
 struct scene_obj_menu {
@@ -398,6 +399,7 @@ struct scene_obj_menu {
 	uint title_id;
 	uint cur_item_id;
 	uint pointer_id;
+	bool wrap;
 	struct list_head item_head;
 };
 
@@ -926,6 +928,18 @@ int scene_menu_select_item(struct scene *scn, uint id, uint sel_id);
  */
 int scene_menu_get_cur_item(struct scene *scn, uint id);
 
+/**
+ * scene_menu_set_wrap() - set whether up/down wrap around the ends of a menu
+ *
+ * By default the highlight stops at the first and last selectable item.
+ *
+ * @scn: Scene to update
+ * @id: ID of menu object to update
+ * @wrap: true to wrap around
+ * Return: 0 if OK, -ENOENT if @id is not a menu
+ */
+int scene_menu_set_wrap(struct scene *scn, uint id, bool wrap);
+
 /**
  * scene_obj_get_hw() - Get width and height of an object in a scene
  *

-- 
2.56.1


