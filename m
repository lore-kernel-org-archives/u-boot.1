Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCDC606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YpFuYFzM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7EyD0Af
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C70C1821CE;
	Sat, 19 Dec 2026 14:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KahSHddqOFzQ; Sat, 19 Dec 2026 14:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 07EB182204
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689452;
	b=LLkSit/VX7p2iEbYRqyqiaKjTU4lm01ky6Af7QEpwMA/QcRl8mqcFAWuWylR+wQ3JKak
	 tcJAVBHnAg7LlGxTRMKeaLrSnXXLbDED0OoKryWWEtSj6VHuW0BmVW9G95LPfIqhlFm/9
	 XbdCw7xRz9/qHkpjnLpaLQxQQs4pTIPwQJTv3ExJvLT7OqAgmVBqP2IMeNK+q9S6pLb2Y
	 9HpCoDgtZyPi2OP73nnHOATQXCdc1apU2fdupZ29oOQeEaySSMtkKQAzdrVnIKxA1o/go
	 hDtEw6kMZ9kq7HmevlXvZuxP7W5boI7Vd7m+y6EgV21BcoS/X3skHrwXtQ7GOg+a3qA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689452;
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
	b=BMlS1izfWfGNEI6YdXYzep9+sGfiPqNRtApTGSfmJFN+vmwN5igcgoTEkoswfV1PP7Ho
	 rRnjz6lJcZ6r26V7GDMV9/CtTdGT3ZU4awq8hSX+n09j83UkTSobLtsBhZnx/B1ijOuGE
	 8ZGkxpgnU0Frg+xWcW3e6/LjKlsJH49kS1a6odu439DL4+Mw7wlpv4IVXdYdm/IKV+OPd
	 +VVlc/5uqUdyJY/pDijYVeLSI3FWZigIIq1ZeHC8V5GB/x2HG8vDnkBlqy7pxu5Zk8FDi
	 +fx1Fcw5Su4pddhDCffXwyTAH5mkQWWsP3zsrM72VUq1kepGMJ6EKVwR0vzcIMNW6GQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689452;
	bh=BAT9JepW+ir+HMA9zIY25dRwm25exRK+Zet8kR62xM8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=YpFuYFzMyvuE0WH/s8XAnWlCDeS+YOS2LR3k/Q8jb+djdutf8GIbyZ9cy4mW7KDdW
	 ycntfHGu/RkrPCG6lI4gCSlWUAttiWL/SeiN1HZZZHOvrp9BAJbi3U/xTVKpi6qKpz
	 +1aFQOnPjD7mUoa9Lnfjb1b9MXQPHZN3dgZ1V+8syxDWvRTdPqjnPRO4NLl89mSUpM
	 45dWECTqHgeSlgnmfYvbockYbLmu8PTY8g4sYOq4WiGUPSXUn5sfPORRhan3l5ndXX
	 akPsJCcR0j9LaJjIAzaqbUL54ZfYOUyu3KderWZyOIeVMN7EWc+GXsN378gK+Iyehc
	 ulCyYPtOUagTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07EB182204;
	Sat, 19 Dec 2026 14:10:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D8EB1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1EE5F40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PEg5iWzjhnTH for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 41E2F4007C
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
 header.a=rsa-sha256 header.s=k20260515 header.b=B7EyD0Af
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 41E2F4007C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3EEB36187A;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 710F31F000DC;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674369;
 bh=BAT9JepW+ir+HMA9zIY25dRwm25exRK+Zet8kR62xM8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=B7EyD0AfPIaUQ9EU38OKQTDDsJC6OZNIP8QJxAAsfQvbFqT4rq20qhUiv3zFiJdaV
 pCo12iq+pHweTCcQblNWJtoKQgTc5Ama07FVqHf8AVJV7rEAKIhVNCpwkCBIOiBbl3
 KYeqNnVfrG7J8xD2A0ZDbcYAKRxJiws9YCn/BlM7xA4KHM5Ksf9yNoTu/aWVkYnYfL
 YcodA0zIPPFV9s7Qgobsjb1l+SoHbwW6w4evnTdJCBgGIn0ImXqK9RrveyHUI8lJX8
 +2pobAnylIbFZjqQHe3Z4F461ebUaGR1VQ+nCXbDolTNvPT4W0ykqzPnHLxMDNwQ16
 kLZq43R/zwsBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 001F7557C1;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:21 +0100
Subject: [PATCH v3 03/19] expo: Allow menus to wrap around
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-3-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3992;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=NgzUxo0tExribITvXSoptgUZf5HoaLLA0GHpDMbPFWM=;
 b=h6qQaqjX/sIcgXPLYoJfYzRI5eQDmYhsRsg5il2ZIlqWXDxM1PYrSZ+pKoHO8o44RcxsCl6Qw
 pJbcxTfYY8BBwCpp1qMLofbypA11QxHpYjBtrU2vsaGpVpKBT+ce0jw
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


