Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0B2606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PL8iLnZe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrcjnJJY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47D116065F;
	Sat, 19 Dec 2026 14:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UJZcWQcKjJyt; Sat, 19 Dec 2026 14:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 640756066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689450;
	b=GK+PFiB156zvwjTWJUBRPZ7QmcCwhPw1Dha7cfYO708JeSDAI9tsaPjBHLmPP/CVzmnz
	 8dfDz4aQ/T9Lb77MLM/fI0GWMqJN07JraToLmMHmZRNoUjXwpofVOqOHRAclPfodH2u/1
	 TwUX5d67v3btgELXcCExIJRZ3Qta5Ul5T4RSsCXdE0b5SfEmnrg1khHmIvjuzIXQAeSow
	 odYuPBzkKyQOYTFklE4aNQYa7Xzm0oAXNl7mHC0KFDj0AWgAS9RrZKL2GKe7BN1MyYMZf
	 UDVx98oP6CWn5CkrI8HYtgd/fH923OcSZniOqSEOnCDEuHc+JzxulfFkkn6pAJyNfxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
	b=mB+MwrYLhoNQrO4Ist3PSCd9Ji2PrBM5J/Yl22NQDkwbbeVdbQMvQ+vVzQE5XRSRBJ/T
	 BZ1kCViHdNXh9yE1aeXEH4lRZZDAibGBCOjcNhay0pegElfz5QfBqMI2N8WKSQOAQCqwm
	 /G8rL0Jgv3jywfYlNjxx3x6oNXJMa+sp8o54jC0xz+qlbetRVyxOFbU8G3iZB4dfQ1n7r
	 hwR5rr10GMLjawla35wW765VIjdjxjVaRKEm+pNikvKo6T59wp5oynAygIL0RozJT1Ub+
	 olYvgIsGaXYywTjZQIgcSMlGNboQpTXgDEpQmALv3UD5sc/gXQzBo4YTA8tuq206oEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrcjnJJY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689450;
	bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=PL8iLnZeuGB958Ag5ILpj5EAgD3MdxjFMGWkI7pAq9kNEBTUJd243TUcLgb7/YxwX
	 GrK/ZGJHhTW5yE4jEBIAjSnRTNS4rsobOUOj4PGfMd76coZzm2r7BaAV0cAmSOZW0V
	 284V5ynaUYc99L+06b9b83Xnjj8kuWbwde6wb95BxXGwjkD0C+t3ECPiQkw4RuSDN8
	 O6O9Fly3qu+BDElYZCd0mHNoiUgUTm41pvmwNZUJsH/rNsjtqKDETmYWgvW2JNbhak
	 cqHKXtX4W+daGFZjhatoJZMoMnvXR3cSvtcnCkr+yAz7V94E1pbR59ZRFXk5K8vjP1
	 xHqpIPbiYMRFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 640756066C;
	Sat, 19 Dec 2026 14:10:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8BB3349B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CE3B860690
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 16kiEj2IZXAX for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07A4160675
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
 header.a=rsa-sha256 header.s=k20260515 header.b=YrcjnJJY
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 07A4160675
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18C6361876;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 24C761F000DA;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674369;
 bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YrcjnJJY0IJKSaGponUihK38kPj+kEWAofZrkrN1Uroliv7kjadudr0owRD2zy91y
 fdCiYtJv9iozovNQvQN/OzTpSQAKuPbnu2z0Uxm50DtqzuvNgPqOaJtDJpJkcmXnmn
 zOaFDDJjjDwBCfuTVBgREV8hUNMMjs7ut/F48BxMUM/mO5JYmQpg6/T3zGbSGhlP2u
 bT2ukfNetYyp++Uff+sr2dqeDjFegpXlGnprza/2Bgx7jS0M5vxZJ3h3EPcdGW/O8U
 xC/+uFciPDgujntT1KGmbCPjP9d5cfPvPAgh5IdqVvJy6T/b6BQzGicyypPeVGgAkt
 1Oo4sVLmz6mXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A1F91557CD;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:24 +0100
Subject: [PATCH v3 06/19] expo: Allow a text object to have its own colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-6-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=4118;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=qHPw+d3tVskX11CM+5gBwBSHSdN/KiuAWWu25DIN6Ok=;
 b=Sw0EYkiZwG9+KO5qjpo28uu+hE+2NdmsWwctqD7VkHgCGljDPcWqlZUTwnOqMiHGo+0sjaBS6
 tNptsS0ZQ7gBnAel8n7o//r7Miiw8ygAgmKiSzIgGjJDx2y7pk2n88F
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add scene_txt_set_colour() to draw a text object in a chosen foreground
colour, on the normal background.

The colour is applied with vidconsole_push_colour(), keeping the
background as it was. While the object is highlighted it keeps the
reverse-video bar.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene.c   | 21 ++++++++++++++++++++-
 include/expo.h | 28 ++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/boot/scene.c b/boot/scene.c
index fa8f540bfb0..9babd765b9f 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -245,6 +245,19 @@ int scene_txt_set_font(struct scene *scn, uint id, const char *font_name,
 	return 0;
 }
 
+int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour)
+{
+	struct scene_obj_txt *txt;
+
+	txt = scene_obj_find(scn, id, SCENEOBJT_TEXT);
+	if (!txt)
+		return log_msg_ret("find", -ENOENT);
+	txt->gen.colour_type = SCENECOL_INDEX;
+	txt->gen.colour = colour;
+
+	return 0;
+}
+
 int scene_obj_set_pos(struct scene *scn, uint id, int x, int y)
 {
 	struct scene_obj *obj;
@@ -526,6 +539,7 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 	enum colour_idx fore, back;
 	struct scene_obj_dims dims;
 	struct scene_obj_bbox bbox;
+	bool tinted = false;
 	const char *str;
 	int ret;
 
@@ -561,6 +575,11 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 		video_fill_part(dev, x - inset, y,
 				obj->bbox.x1, obj->bbox.y1,
 				vid_priv->colour_bg);
+	} else if (gen->colour_type != SCENECOL_NONE) {
+		tinted = true;
+		vidconsole_push_colour(cons, gen->colour, back, &old);
+		/* only the foreground is changed */
+		vid_priv->colour_bg = old.colour_bg;
 	}
 
 	mline = alist_get(&gen->lines, 0, typeof(*mline));
@@ -592,7 +611,7 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 		vidconsole_set_cursor_pos(cons, x, y);
 		vidconsole_put_stringn(cons, str + mline->start, mline->len);
 	}
-	if (obj->flags & SCENEOF_POINT)
+	if ((obj->flags & SCENEOF_POINT) || tinted)
 		vidconsole_pop_colour(cons, &old);
 
 	return 0;
diff --git a/include/expo.h b/include/expo.h
index 46eb6b8e833..4d5d8b2a4cc 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -12,6 +12,7 @@
 #include <dm/ofnode_decl.h>
 #include <linux/bitops.h>
 #include <linux/list.h>
+#include <video.h>
 
 struct udevice;
 
@@ -346,12 +347,25 @@ struct scene_obj_img {
 	char *data;
 };
 
+/**
+ * enum scene_colour_t - how an object's colour is specified
+ *
+ * @SCENECOL_NONE: Use the default colour
+ * @SCENECOL_INDEX: Use a console colour, enum colour_idx
+ */
+enum scene_colour_t {
+	SCENECOL_NONE,
+	SCENECOL_INDEX,
+};
+
 /**
  * struct scene_txt_generic - Generic information common to text objects
  *
  * @str_id: ID of the text string to display
  * @font_name: Name of font (allocated by caller)
  * @font_size: Nominal size of font in pixels
+ * @colour_type: How @colour is to be interpreted, SCENECOL_NONE for default
+ * @colour: Foreground colour to use, depending on @colour_type
  * @lines: alist of struct vidconsole_mline with a separate record for each
  *	line of text
  */
@@ -359,6 +373,8 @@ struct scene_txt_generic {
 	uint str_id;
 	const char *font_name;
 	uint font_size;
+	enum scene_colour_t colour_type;
+	uint colour;
 	struct alist lines;
 };
 
@@ -805,6 +821,18 @@ int scene_txt_set_font(struct scene *scn, uint id, const char *font_name,
 int scene_txted_set_font(struct scene *scn, uint id, const char *font_name,
 			 uint font_size);
 
+/**
+ * scene_txt_set_colour() - Set the foreground colour of a text object
+ *
+ * The colour is ignored while the object is highlighted.
+ *
+ * @scn: Scene to update
+ * @id: ID of text object to update
+ * @colour: Foreground colour to use
+ * Return: 0 if OK, -ENOENT if @id is not a text object
+ */
+int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour);
+
 /**
  * scene_obj_set_pos() - Set the postion of an object
  *

-- 
2.56.1


